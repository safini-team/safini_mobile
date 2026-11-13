# Backend-controlled iPhone child mode

> **Removed.** The app no longer reads `ios_child_mode_enabled`: child mode is
> open on iPhone in every build from the release that follows this change, and
> the backend flag has no effect on it. Older builds still follow the flag.
> Everything below is historical.

> Current implementation, release status and continuation checklist: [iPhone child handoff](ios-child-handoff.md).
> Earlier dated audit conclusions below are historical evidence.

The compatible app reads `GET /v1/system/feature-flags`:

```json
{"flags":{"ios_child_mode_enabled":false}}
```

Backend draft: [safini-api #128](https://github.com/safini-team/safini-api/pull/128).
Its migration seeds the flag false. No production migration, deployment or flag
change has been performed. The mobile change is stacked on the iPhone QA drafts;
those changes still require review and physical Screen Time acceptance.

## Operation

After deploying the backend and installing this compatible mobile build, a backend
operator can run these commands with the intended database environment:

```sh
python -m scripts.feature_flags list
python -m scripts.feature_flags set ios_child_mode_enabled true
python -m scripts.feature_flags set ios_child_mode_enabled false
```

The backend runbook explains the equivalent SQL. The flag is global for compatible
iPhone builds, not a QA-account allowlist. It replaces the old compile-time gate
in Debug, Profile and Release. `IOS_CHILD_MODE_PREVIEW` no longer bypasses it.
Existing App Store binaries and the earlier preview IPA need a mobile update
before a backend toggle can control them.

The app fetches on launch and resume, then every 60 seconds while foregrounded.
A read has a three-second total deadline. Only literal boolean true opens child
mode. Missing or malformed values, old-server 404s, timeouts and network errors
close access. No enabled value is stored persistently. Current child routes and
the role chooser rebuild when config changes; restored sessions pass through the
same route gate. Parent access and Android child access are independent.

False closes access without signing out, clearing pairing, revoking permission,
or lifting saved native shields/limits. A config outage therefore cannot unlock
protected apps. Native restrictions are still device-local; a backgrounded or
offline phone cannot receive an immediate remote rollback. Use Apple's on-device
Screen Time controls if restrictions themselves need removal. The flag is an
availability control and is not a substitute for API authorization.

## Validation and remaining acceptance

Unit/widget tests cover false defaults, strict parsing, live open/close, role
labels, restored-route behavior, failed reads after true, deadlines, concurrent
refresh/disposal, launch/poll/resume and suspended background polling. The guarded
simulator test `integration_test/ios_remote_feature_flag_test.dart` uses only 14 PM
and a real localhost candidate backend; it never writes production flags.

The existing [launch checklist](ios-child-launch-checklist.md) records the separate
Screen Time inventory/enforcement blockers. This gate change does not prove real
per-app selection, shielding, timed redemption, offline enforcement, termination,
reboot, or midnight reset. The user owns that physical validation. A final store
release also needs the matching distribution export and signing checks.

Final local validation: **987 Flutter tests passed, one existing skip; analysis
clean.** Backend **881 tests** and required lint pass, with both backend CI jobs
green. The real 14 PM test passed in **120 seconds** using actual 60-second
polling and real Postgres operator changes false → true → false. Login, approved
authorization, child identity and selection count were retained. No production
flag changed and no permission was requested.

[Sanitized validation receipt](ios-child-validation/remote-feature-flag-validation.json).
