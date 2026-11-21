.PHONY: help version version-check bump-build bump-patch bump-minor increment-build \
	build-ios build-android build build-ios-plain build-android-plain clean icons generate get openapi screenshots \
	sb-doctor release-android release-ios release hotfix-start \
	patch-android patch-ios patch patch-preview-android patch-preview-ios \
	patch-promote patch-rollback

PYTHON ?= python3
VERSION_PY := $(PYTHON) scripts/pubspec_version.py

# Default target: list commands
help:
	@echo "Safini Makefile commands:"
	@echo "  make get             - Fetch dependencies (flutter pub get)"
	@echo "  make version         - Show store version + bump rules (pubspec.yaml)"
	@echo "  make version-check   - Fail if version is behind origin/main or mixed in a PR"
	@echo "  make bump-build      - +N+1; every Play / TestFlight upload. Main only."
	@echo "  make bump-patch      - 1.0.9+N -> 1.0.10+N+1 (fixes). Main only."
	@echo "  make bump-minor      - 1.0.9+N -> 1.1.0+N+1 (features). Main only."
	@echo "  make generate        - Run codegen (intl + build_runner: freezed/json_serializable)"
	@echo "  make openapi         - Refresh lib/api_reference/api.json from production"
	@echo "  make icons           - Generate app launcher icons (flutter_launcher_icons)"
	@echo "  make screenshots     - EN+RU shots from the iOS simulator + Android emulator (LANGS=, SCREENS=)"
	@echo "  make build-ios       - store build = make release-ios (Shorebird, patchable)"
	@echo "  make build-android   - store build = make release-android (Shorebird, patchable)"
	@echo "  make build           - store builds for both = make release"
	@echo "  make build-ios-plain / build-android-plain - plain Flutter, no bump, NEVER upload these"
	@echo "  make clean           - Clean build artifacts and re-fetch dependencies"
	@echo ""
	@echo "Shorebird code push (docs/shorebird.md):"
	@echo "  make sb-doctor                  - CLI health + Flutter versions Shorebird supports"
	@echo "  make release-android            - bump-build, shorebird release (.aab+.apk), tag v<version>"
	@echo "  make release-ios                - bump-build, shorebird release (.ipa), tag v<version>"
	@echo "  make release                    - one bump, both platforms, one tag"
	@echo "  make hotfix-start RELEASE=1.0.9+34   - branch hotfix/<release> from its tag"
	@echo "  make patch-android RELEASE=...  - patch that release (TRACK=staging by default)"
	@echo "  make patch-ios RELEASE=...      - same for iOS;  make patch = both"
	@echo "  make patch-preview-android RELEASE=...  - install release + staging patch on a device"
	@echo "  make patch-preview-ios RELEASE=..."
	@echo "  make patch-promote RELEASE=... PATCH=N   - staging -> stable (all users)"
	@echo "  make patch-rollback RELEASE=... PATCH=N  - pull a bad patch"
	@echo "  NO_BUMP=1 make release-ios      - finish a release whose other platform already shipped"
	@echo ""
	@echo "Version bumps refuse feature branches and a stale main (git pull first)."
	@echo "Override only for a known store upload: FORCE=1 make bump-build"

# Fetch dependencies
get:
	flutter pub get

version:
	@$(VERSION_PY) show

# CI and pre-PR: VERSION_CHECK_PR=1 also rejects mixing a bump with other files.
version-check:
	@$(VERSION_PY) check $(if $(filter 1,$(VERSION_CHECK_PR)),--pr,)

# Increment the build number (the +N suffix) in pubspec.yaml
bump-build increment-build:
	@$(VERSION_PY) bump build $(if $(filter 1,$(FORCE)),--force,)

bump-patch:
	@$(VERSION_PY) bump patch $(if $(filter 1,$(FORCE)),--force,)

bump-minor:
	@$(VERSION_PY) bump minor $(if $(filter 1,$(FORCE)),--force,)

# Generate localization + freezed/json_serializable sources
generate:
	flutter pub run intl_utils:generate
	flutter pub run build_runner build --delete-conflicting-outputs

# Refresh the vendored OpenAPI spec. CI fails when it and api.safini.fun
# describe different routes, and the indentation has to match or the diff is
# the whole file.
openapi:
	@curl -fsS --max-time 30 https://api.safini.fun/openapi.json \
	| python3 -c "import json, sys; json.dump(json.load(sys.stdin), sys.stdout, indent=2, ensure_ascii=False); print()" \
	> lib/api_reference/api.json
	@echo "lib/api_reference/api.json refreshed from api.safini.fun"

# PR screenshots: artifacts/screenshots/<branch>/. Knobs in commands/screenshots.md.
LANGS ?= en ru
SCREENS ?= today tasks limits family
screenshots:
	@LANGS="$(LANGS)" SCREENS="$(SCREENS)" $(PYTHON) tool/screenshots/shoot.py

# Generate app launcher icons
icons:
	flutter pub run flutter_launcher_icons

# Store builds are always Shorebird releases (docs/shorebird.md). 1.1.5 went to
# the stores as a plain `flutter build ipa` and can never receive a patch.
build-ios: release-ios
build-android: release-android
build: release

# Plain Flutter builds for local checks only: no bump, not patchable. Never
# upload these to the App Store or Play.
build-ios-plain:
	flutter build ipa --release

build-android-plain:
	flutter build appbundle --release
	flutter build apk --release

# ---------------------------------------------------------------------------
# Shorebird code push. How it works and the rules: docs/shorebird.md
#
# release-*  = store build + Shorebird baseline + git tag v<version>.
# patch-*    = Dart-only fix pushed over the air to ONE existing release.
#              Built from hotfix/<release>, never from main, never bumps version.
# ---------------------------------------------------------------------------
SHOREBIRD ?= shorebird
SB_GUARD := $(PYTHON) scripts/shorebird_guard.py

# Must equal VERSION in .github/actions/flutter/action.yml, the Flutter CI
# tests with (the guard checks).
# Patches reuse the release's Flutter version automatically.
SB_FLUTTER_VERSION ?= 3.47.1

APP_VERSION := $(shell sed -n 's/^version:[[:space:]]*//p' pubspec.yaml)
RELEASE ?= $(APP_VERSION)
TRACK ?= staging
PATCH ?=

SB_BUMP = $(if $(filter 1,$(NO_BUMP)),@echo "[shorebird] NO_BUMP=1: releasing current $(APP_VERSION)",@$(VERSION_PY) bump build $(if $(filter 1,$(FORCE)),--force,))
SB_DEPS_FLAG = $(if $(filter 1,$(SB_ALLOW_DEPS)),--allow-deps,)
SB_RETRY_FLAG = $(if $(filter 1,$(NO_BUMP)),--retry,)

# The repo's shared debug key: its SHA-1 is registered for Google Sign-In, so a
# preview build can still sign in. Uninstall the Play build first (signatures differ).
SB_PREVIEW_ANDROID_KS := --ks android/app/debug.keystore --ks-pass pass:android --ks-key-alias androiddebugkey

sb-doctor:
	$(SHOREBIRD) doctor
	$(SHOREBIRD) flutter versions list

release-android:
	@$(SB_GUARD) release-preflight --flutter-version $(SB_FLUTTER_VERSION) $(SB_RETRY_FLAG)
	@$(SB_GUARD) maps-key
	$(SB_BUMP)
	@$(SB_GUARD) release-tag-free $(SB_RETRY_FLAG)
	$(SHOREBIRD) release android --flutter-version=$(SB_FLUTTER_VERSION) --artifact aab
	@$(SB_GUARD) release-tag

release-ios:
	@$(SB_GUARD) release-preflight --flutter-version $(SB_FLUTTER_VERSION) $(SB_RETRY_FLAG)
	$(SB_BUMP)
	@$(SB_GUARD) release-tag-free $(SB_RETRY_FLAG)
	$(SHOREBIRD) release ios --flutter-version=$(SB_FLUTTER_VERSION)
	@$(SB_GUARD) release-tag

release:
	@$(SB_GUARD) release-preflight --flutter-version $(SB_FLUTTER_VERSION) $(SB_RETRY_FLAG)
	@$(SB_GUARD) maps-key
	$(SB_BUMP)
	@$(SB_GUARD) release-tag-free $(SB_RETRY_FLAG)
	$(SHOREBIRD) release android --flutter-version=$(SB_FLUTTER_VERSION) --artifact aab
	$(SHOREBIRD) release ios --flutter-version=$(SB_FLUTTER_VERSION)
	@$(SB_GUARD) release-tag

hotfix-start:
	@$(SB_GUARD) hotfix-start --release $(RELEASE)

patch-android:
	@$(SB_GUARD) patch-preflight --release $(RELEASE) --track $(TRACK) $(SB_DEPS_FLAG)
	$(SHOREBIRD) patch android --release-version=$(RELEASE) --track=$(TRACK)

patch-ios:
	@$(SB_GUARD) patch-preflight --release $(RELEASE) --track $(TRACK) $(SB_DEPS_FLAG)
	$(SHOREBIRD) patch ios --release-version=$(RELEASE) --track=$(TRACK)

patch:
	@$(SB_GUARD) patch-preflight --release $(RELEASE) --track $(TRACK) $(SB_DEPS_FLAG)
	$(SHOREBIRD) patch android --release-version=$(RELEASE) --track=$(TRACK)
	$(SHOREBIRD) patch ios --release-version=$(RELEASE) --track=$(TRACK)

patch-preview-android:
	$(SHOREBIRD) preview --platform android --release-version=$(RELEASE) --track=$(TRACK) $(SB_PREVIEW_ANDROID_KS)

patch-preview-ios:
	$(SHOREBIRD) preview --platform ios --release-version=$(RELEASE) --track=$(TRACK)

patch-promote:
	@test -n "$(PATCH)" || { echo "PATCH is required: make patch-promote RELEASE=$(RELEASE) PATCH=1"; exit 1; }
	$(SHOREBIRD) patches promote --release-version=$(RELEASE) --patch-number=$(PATCH)

patch-rollback:
	@test -n "$(PATCH)" || { echo "PATCH is required: make patch-rollback RELEASE=$(RELEASE) PATCH=1"; exit 1; }
	$(SHOREBIRD) patches rollback --release-version=$(RELEASE) --patch-number=$(PATCH)

# Clean build artifacts then re-fetch dependencies
clean:
	flutter clean
	flutter pub get
