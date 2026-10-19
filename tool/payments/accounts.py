#!/usr/bin/env python3
"""Provision only new, disposable payment QA users; keep credentials out of Git.

python3 tool/payments/accounts.py prepare --ssh-host ubuntu@HOST --output /tmp/payment-e2e.json
python3 tool/payments/accounts.py cleanup --ssh-host ubuntu@HOST --output /tmp/payment-e2e.json

The remote API container supplies its own Supabase admin credentials. They never
leave the server. Cleanup validates both the QA metadata and exact account IDs.
"""
import argparse
import base64
import json
import os
from pathlib import Path
import subprocess
import shlex
import uuid

REMOTE = r'''
import json, secrets, sys, urllib.request, urllib.error
from app.utils.config import get_env_config
c = get_env_config()
args = json.loads(sys.stdin.read())
def request(path, method='GET', body=None):
    req = urllib.request.Request(c.SUPABASE_URL.rstrip('/')+'/auth/v1'+path,
        data=None if body is None else json.dumps(body).encode(), method=method,
        headers={'Content-Type':'application/json', 'apikey':c.SUPABASE_SERVICE_ROLE_KEY,
                 'Authorization':'Bearer '+c.SUPABASE_SERVICE_ROLE_KEY})
    with urllib.request.urlopen(req, timeout=30) as r:
        raw = r.read()
        return json.loads(raw) if raw else {}
if args['mode'] == 'prepare':
    users = []
    try:
        for label in ['A', 'B', 'C']:
            email = 'qa.paywall.'+args['run']+'.'+label.lower()+'@safini.test'
            password = secrets.token_urlsafe(32)
            user = request('/admin/users', 'POST', {'email':email, 'password':password,
                'email_confirm':True, 'user_metadata':{'payment_e2e_run':args['run']}})
            users.append({'id':user['id'], 'email':email, 'password':password})
    except Exception:
        for user in users:
            request('/admin/users/'+user['id'], 'DELETE')
        raise
    print(json.dumps({'run':args['run'], 'users':users}))
else:
    for user in args['users']:
        try:
            found = request('/admin/users/'+user['id'])
        except urllib.error.HTTPError as e:
            if e.code == 404: continue
            raise
        assert found['email'] == user['email']
        assert found['user_metadata'].get('payment_e2e_run') == args['run']
        session = request('/token?grant_type=password', 'POST',
            {'email':user['email'], 'password':user['password']})
        headers = {'Authorization':'Bearer '+session['access_token']}
        # The normal endpoint removes the family, profile and auth account.
        urllib.request.urlopen(urllib.request.Request('https://api.safini.fun/v1/me',
            headers=headers), timeout=30).close()
        urllib.request.urlopen(urllib.request.Request('https://api.safini.fun/v1/me',
            method='DELETE', headers=headers), timeout=30).close()
    print('Disposable accounts and their API data cleaned up')
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['prepare', 'cleanup'])
    parser.add_argument('--ssh-host', required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--apple-sandbox', action='store_true',
        help='Prepare accounts for a development-signed physical Apple test')
    args = parser.parse_args()
    if args.mode == 'prepare':
        if args.output.exists():
            parser.error('Output already exists; clean up that run first')
        key_name = 'REVENUECAT_IOS_KEY' if args.apple_sandbox else 'REVENUECAT_TEST_KEY'
        store_key = os.environ.get(key_name, '')
        prefix = 'appl_' if args.apple_sandbox else 'test_'
        if not store_key.startswith(prefix):
            parser.error(key_name+' must start with '+prefix)
        payload = {'mode':args.mode, 'run':uuid.uuid4().hex}
    else:
        payload = json.loads(args.output.read_text())
        payload['mode'] = args.mode
    # Pass JSON over stdin. Keep credentials out of command arguments and logs.
    encoded = base64.b64encode(REMOTE.encode()).decode()
    command = 'docker exec -i safini-api python -c '+shlex.quote(
        "import base64; exec(base64.b64decode('"+encoded+"'))")
    result = subprocess.run(['ssh', '-o', 'BatchMode=yes', args.ssh_host, command],
        input=json.dumps(payload), capture_output=True, text=True, check=True)
    if args.mode == 'prepare':
        data = json.loads(result.stdout)
        data['REVENUECAT_IOS_KEY'] = store_key
        if args.apple_sandbox:
            data['E2E_APPLE_SANDBOX'] = True
        for label, user in zip(['A', 'B', 'C'], data['users']):
            data['E2E_EMAIL_'+label] = user['email']
            data['E2E_PASSWORD_'+label] = user['password']
        fd = os.open(args.output, os.O_CREAT | os.O_EXCL | os.O_WRONLY, 0o600)
        with os.fdopen(fd, 'w') as f:
            json.dump(data, f)
        print('Created 3 disposable payment QA accounts; private manifest:', args.output)
    else:
        print(result.stdout.strip())


if __name__ == '__main__':
    main()
