import contextlib
import io
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

from plan import dependencies_changed, select, verify


class CheckSelectionTest(unittest.TestCase):
    def test_docs_and_screenshots_do_not_build_apps(self):
        plan = select(['README.md', 'commands/payments.md', 'docs/pr-screenshots/a.png',
                       '.github/pull_request_template.md'])
        self.assertFalse(any(plan.values()))

    def test_dart_change_keeps_full_flutter_suite_without_native_builds(self):
        for path in ('lib/features/intro/trial_flow_page.dart',
                     'test/pro_paywall_test.dart', 'integration_test/onboarding_test.dart',
                     'test_driver/integration.dart', 'assets/mascot/fini.png'):
            with self.subTest(path=path):
                plan = select([path])
                self.assertTrue(plan['flutter'])
                self.assertFalse(plan['android'] or plan['ios'] or plan['swift'])

    def test_native_changes_and_deletions_keep_the_matching_platform(self):
        android = select(['android/app/src/main/kotlin/com/safini/app/BlockingPolicy.kt'])
        self.assertTrue(android['android'])
        self.assertFalse(android['flutter'] or android['ios'])
        ios = select(['ios/ScreenTimeShared/ScreenTimePolicyModel.swift'])
        self.assertTrue(ios['ios'] and ios['swift'])
        self.assertFalse(ios['flutter'] or ios['android'])

    def test_swift_test_edit_does_not_compile_the_entire_iphone_app(self):
        plan = select(['test/native/ScreenTimePolicyTests.swift', 'Package.swift'])
        self.assertTrue(plan['swift'])
        self.assertFalse(plan['flutter'] or plan['ios'] or plan['android'])

    def test_meta_measurement_sources_and_tests_select_swift_checks(self):
        source = select(['ios/MetaMeasurement/MetaPurchaseMeasurement.swift'])
        self.assertTrue(source['swift'] and source['ios'])
        tests = select(['test/meta_native/MetaPurchaseMeasurementTests.swift'])
        self.assertTrue(tests['swift'])
        self.assertFalse(tests['flutter'] or tests['ios'] or tests['android'])

    def test_native_bridges_and_startup_keep_both_builds(self):
        for path in ('lib/features/subscription/pro_store.dart', 'lib/main.dart',
                     'lib/core/analytics/meta_app_events.dart',
                     'lib/core/notifications/foreground_notifications.dart',
                     'lib/features/child/data/services/screen_time_service.dart'):
            with self.subTest(path=path):
                plan = select([path])
                self.assertTrue(plan['flutter'] and plan['android'] and plan['ios'])

    def test_plugin_and_lock_changes_keep_both_builds(self):
        for paths in (['pubspec.lock'], ['pubspec.yaml']):
            plan = select(paths, dependencies=True)
            self.assertTrue(plan['flutter'] and plan['android'] and plan['ios'])

    def test_version_only_bump_needs_only_the_version_guard(self):
        old = 'name: safini\nversion: 1.0.0+1\ndependencies:\n  flutter: any\n'
        new = old.replace('1.0.0+1', '1.0.1+2')
        self.assertFalse(dependencies_changed(['pubspec.yaml'], old, new))
        self.assertFalse(dependencies_changed(
            ['pubspec.yaml'], old.replace('dependencies:', '\ndependencies:'), new))
        self.assertTrue(select(['pubspec.yaml'])['version'])
        self.assertFalse(select(['pubspec.yaml'])['flutter'])
        self.assertTrue(dependencies_changed(['pubspec.yaml'], old, new + 'new: value\n'))
        self.assertTrue(dependencies_changed(['pubspec.lock'], old, old))

    def test_localization_and_api_checks_follow_their_own_inputs(self):
        self.assertTrue(select(['lib/core/translation/l10n/intl_ru.arb'])['localization'])
        self.assertTrue(select(['lib/api_reference/api.json'])['openapi'])
        self.assertFalse(select(['lib/features/parent/data/family.dart'])['openapi'])

    def test_ci_edits_and_manual_run_exercise_every_check(self):
        for plan in (select(['.github/workflows/ci.yml']),
                     select(['scripts/ci/plan.py']), select([], full=True)):
            self.assertTrue(all(plan.values()))

    def test_gate_rejects_failed_canceled_or_missing_selected_checks(self):
        outputs = {'flutter': 'true', 'android': 'false', 'ios': 'false', 'swift': 'false'}
        needs = {'checks': {'result': 'success', 'outputs': outputs},
                 'analyze-and-test': {'result': 'success'},
                 'android': {'result': 'skipped'}, 'native': {'result': 'skipped'}}
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(verify(needs), [])
            for result in ('failure', 'cancelled', 'skipped'):
                needs['analyze-and-test']['result'] = result
                self.assertTrue(verify(needs))
            needs['checks']['result'] = 'failure'
            self.assertTrue(verify(needs))


class GitDiffPlanTest(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.git('-c', 'init.defaultBranch=main', 'init', '--quiet')
        self.write('pubspec.yaml', 'name: safini\nversion: 1.0.0+1\n')
        self.write('android/policy.kt', 'original\n')
        self.base = self.commit()

    def git(self, *args):
        return subprocess.check_output(['git', *args], cwd=self.root).decode().strip()

    def write(self, path, value):
        target = self.root / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(value)

    def commit(self):
        self.git('add', '.')
        self.git('-c', 'user.name=CI Test', '-c', 'user.email=ci@example.invalid',
                 'commit', '--quiet', '-m', 'synthetic change')
        return self.git('rev-parse', 'HEAD')

    def run_plan(self, base=None, kind='pull_request'):
        event = {'pull_request': {'base': {'sha': base or self.base}},
                 'before': base or self.base}
        self.write('event.json', json.dumps(event))
        env = dict(os.environ, GITHUB_EVENT_NAME=kind,
                   GITHUB_EVENT_PATH=str(self.root / 'event.json'),
                   GITHUB_OUTPUT=str(self.root / 'outputs'),
                   GITHUB_STEP_SUMMARY=str(self.root / 'summary'))
        result = subprocess.check_output(
            [sys.executable, str(Path(__file__).with_name('plan.py').resolve()), 'plan'],
            cwd=self.root, env=env)
        return json.loads(result)

    def test_pr_uses_all_commits_not_only_the_last_docs_commit(self):
        self.write('android/policy.kt', 'updated\n')
        self.commit()
        self.write('README.md', 'docs follow-up\n')
        self.commit()
        plan = self.run_plan()
        self.assertTrue(plan['android'])
        self.assertFalse(plan['ios'] or plan['flutter'])

    def test_deleted_native_file_is_not_hidden_by_rename_detection(self):
        self.git('mv', 'android/policy.kt', 'archived-policy.txt')
        self.commit()
        self.assertTrue(self.run_plan()['android'])

    def test_dart_only_push_selects_flutter(self):
        self.write('lib/page.dart', 'class Page {}\n')
        self.commit()
        plan = self.run_plan(kind='push')
        self.assertTrue(plan['flutter'])
        self.assertFalse(plan['android'] or plan['ios'])

    def test_unavailable_base_runs_every_check(self):
        self.assertTrue(all(self.run_plan(base='f' * 40).values()))


if __name__ == '__main__':
    unittest.main()
