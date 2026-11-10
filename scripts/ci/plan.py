#!/usr/bin/env python3
"""Select checks from the complete PR diff; no GitHub API or third-party action."""
import argparse
import json
import os
import re
import subprocess
from pathlib import Path


BRIDGES = (
    'lib/core/notifications/',
    'lib/core/platform/',
    'lib/core/di/',
    'lib/features/child/data/services/',
)
NATIVE_INPUTS = {'.metadata', '.fvmrc', 'lib/main.dart',
                 'lib/core/analytics/meta_app_events.dart',
                 'lib/features/subscription/pro_store.dart'}


def select(paths, *, dependencies=False, full=False):
    paths = set(paths)
    infrastructure = any(p.startswith(('.github/workflows/', '.github/actions/',
                                       'scripts/ci/')) for p in paths)
    full = full or infrastructure
    bridge = bool(paths & NATIVE_INPUTS) or any(
        p.startswith(BRIDGES) for p in paths)
    return {
        'flutter': full or dependencies or any(
            p.startswith(('lib/', 'assets/', 'integration_test/', 'test_driver/'))
            or (p.startswith('test/') and not p.startswith(('test/native/', 'test/meta_native/')))
            or p in {'analysis_options.yaml', 'build.yaml', 'l10n.yaml'}
            for p in paths),
        'android': full or dependencies or bridge or any(
            p.startswith('android/') for p in paths),
        'ios': full or dependencies or bridge or any(
            p.startswith('ios/') for p in paths),
        'swift': full or any(p.startswith(('ios/ScreenTimeShared/', 'ios/MetaMeasurement/',
                                          'test/native/', 'test/meta_native/'))
                            or p in {'Package.swift', 'Package.resolved'} for p in paths),
        'localization': full or dependencies or any(
            p.startswith('lib/core/translation/') for p in paths),
        'openapi': full or any(p.startswith('lib/api_reference/') for p in paths),
        'version': full or 'pubspec.yaml' in paths or 'scripts/pubspec_version.py' in paths,
    }


def dependencies_changed(paths, old_pubspec, new_pubspec):
    if 'pubspec.lock' in paths:
        return True
    if 'pubspec.yaml' not in paths:
        return False
    # A store-version-only bump does not change the plugin graph or Dart code.
    def without_version(text):
        # The version bump script also consumes the adjacent blank line.
        return [line.rstrip() for line in text.splitlines()
                if line.strip() and not re.match(r'^version:', line)]
    return without_version(old_pubspec) != without_version(new_pubspec)


def git(*args):
    return subprocess.check_output(['git', *args])


def plan_event():
    event = json.loads(Path(os.environ['GITHUB_EVENT_PATH']).read_text())
    kind = os.environ['GITHUB_EVENT_NAME']
    if kind == 'workflow_dispatch':
        return select([], full=True)
    base = (event['pull_request']['base']['sha'] if kind == 'pull_request'
            else event.get('before', ''))
    # A new branch or unavailable base must run everything, never silently skip.
    if not base or set(base) == {'0'} or subprocess.run(
            ['git', 'cat-file', '-e', base + '^{commit}'], capture_output=True).returncode:
        return select([], full=True)
    revision = base + ('...HEAD' if kind == 'pull_request' else '..HEAD')
    paths = git('diff', '--no-renames', '--name-only', '-z', revision).decode().split('\0')
    old = git('show', base + ':pubspec.yaml').decode() if 'pubspec.yaml' in paths else ''
    new = Path('pubspec.yaml').read_text() if 'pubspec.yaml' in paths else ''
    return select(paths, dependencies=dependencies_changed(paths, old, new))


def verify(needs):
    checks = needs['checks']
    if checks['result'] != 'success':
        return ['PR checks did not succeed']
    outputs = checks['outputs']
    required = {'analyze-and-test': outputs['flutter'] == 'true',
                'android': outputs['android'] == 'true',
                'native': outputs['ios'] == 'true' or outputs['swift'] == 'true'}
    errors = []
    for job, selected in required.items():
        result = needs[job]['result']
        print(f'{job}: {result}' + ('' if selected else ' (not needed for this diff)'))
        if (selected and result != 'success') or result not in {'success', 'skipped'}:
            errors.append(f'{job}: expected {"success" if selected else "success/skipped"}, got {result}')
    return errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=['plan', 'verify'])
    args = parser.parse_args()
    if args.command == 'verify':
        errors = verify(json.loads(os.environ['CI_NEEDS']))
        for error in errors:
            print('::error::' + error)
        raise SystemExit(bool(errors))
    plan = plan_event()
    with open(os.environ['GITHUB_OUTPUT'], 'a') as output:
        for name, enabled in plan.items():
            output.write(f'{name}={str(enabled).lower()}\n')
    with open(os.environ['GITHUB_STEP_SUMMARY'], 'a') as summary:
        summary.write('## Checks selected for this diff\n\n| Check | Run |\n| --- | --- |\n')
        for name, enabled in plan.items():
            summary.write(f'| {name} | {"yes" if enabled else "not needed"} |\n')
    print(json.dumps(plan, indent=2))


if __name__ == '__main__':
    main()
