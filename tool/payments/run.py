#!/usr/bin/env python3
"""Run the real SDK/API integration test on an isolated iOS simulator.

python3 tool/payments/run.py --device UDID --defines /tmp/payment-e2e.json \
    --output /tmp/payment-e2e-results

Requires Flutter, Maestro, JDK 17, and freshly provisioned disposable accounts.
The native dialogs belong to RevenueCat's Test Store; no Apple charges occur.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--device', required=True)
    parser.add_argument('--defines', required=True, type=Path)
    parser.add_argument('--output', required=True, type=Path)
    parser.add_argument('--wait-renewal', action='store_true')
    args = parser.parse_args()
    data = json.loads(args.defines.read_text())
    assert data['REVENUECAT_IOS_KEY'].startswith('test_')
    assert all(u['email'].startswith('qa.paywall.') for u in data['users'])
    args.output.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    env.setdefault('JAVA_HOME', '/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home')
    process = subprocess.Popen([
        'flutter', 'test', 'integration_test/payments_test.dart',
        '-d', args.device, '--dart-define-from-file='+str(args.defines),
        '--dart-define=E2E_WAIT_RENEWAL='+str(args.wait_renewal).lower(),
        '--reporter', 'expanded',
    ], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, bufsize=1)
    checks = []
    native_failed = False
    actions = {'cancel':'Cancel', 'failure':'Test failed purchase',
               'success':'Test valid purchase'}
    try:
        with (args.output/'flutter.log').open('w') as log:
            for line in process.stdout:
                # Do not print auth tokens or account credentials even if an SDK does.
                if any(secret in line for u in data['users'] for secret in [u['password']]):
                    line = '[redacted credential log]\n'
                log.write(line)
                log.flush()
                print(line, end='', flush=True)
                sheet = re.search(r'PAYMENT_E2E_SHEET (cancel|failure|success)', line)
                if sheet:
                    response = sheet.group(1)
                    flow = args.output/(response+'.yaml')
                    flow.write_text('appId: com.safini.app\n---\n'
                        '- launchApp:\n    stopApp: false\n'
                        '- extendedWaitUntil:\n    visible: "Test Store Purchase"\n    timeout: 40000\n'
                        '- takeScreenshot: '+response+'-sheet\n'
                        '- tapOn: "'+actions[response]+'"\n')
                    native = subprocess.run(['maestro', '--device', args.device, 'test',
                        '--test-output-dir', str(args.output), str(flow)],
                        env=env, timeout=80)
                    if native.returncode:
                        native_failed = True
                        print('Native driver failed; waiting for test teardown', flush=True)
                check = re.search(r'PAYMENT_E2E_CHECK (\w+)', line)
                if check:
                    checks.append(check.group(1))
                    subprocess.run(['xcrun', 'simctl', 'io', args.device, 'screenshot',
                        str(args.output/(check.group(1)+'.png'))],
                        check=True, capture_output=True)
        code = process.wait(timeout=60)
        if native_failed:
            code = 1
    finally:
        if process.poll() is None:
            process.terminate()
            process.wait(timeout=30)
        (args.output/'results.json').write_text(json.dumps({'checks':checks,
            'exit_code':process.returncode, 'native_driver_failed':native_failed}, indent=2))
    raise SystemExit(code)


if __name__ == '__main__':
    main()
