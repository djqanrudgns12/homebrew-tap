# djqanrudgns12/homebrew-tap

[슉쇽 ShookShok](https://shookshok.link/)을 Homebrew로 설치하는 탭입니다.
A Homebrew tap for [ShookShok (슉쇽)](https://shookshok.link/), a free, open-source (MIT) screen annotation, capture, live zoom and recording tool.

```bash
brew install djqanrudgns12/tap/shookshok
```

## 한국어

- **대상**: Apple Silicon(M 시리즈) Mac, macOS 14 이상
- **처음 열 때**: 슉쇽 macOS 판은 Apple 공증을 받지 않은 자체 서명 앱이라 처음 실행할 때 확인 창이 뜰 수 있습니다. 시스템 설정 › 개인정보 보호 및 보안 아래쪽에서 열기를 허용한 뒤 다시 실행하세요.
- **권한**: 시작 마법사가 화면 기록(필수)·손쉬운 사용(권장) 권한 화면으로 안내합니다. 화면 기록은 스위치를 켠 뒤 앱을 다시 시작해야 반영되는 경우가 많습니다. 자세한 내용은 [Mac에서 쓰기](https://shookshok.link/guides/mac/)를 보세요.
- **업데이트**: 앱 안에서 업데이트됩니다. Homebrew로 올리려면 `brew upgrade --cask --greedy shookshok`
- **삭제**: `brew uninstall --cask shookshok` (설정·캐시까지 지우려면 `brew uninstall --zap --cask shookshok`)

## English

- **Requires**: Apple Silicon Mac, macOS 14 Sonoma or later
- **First launch**: the macOS build is self-signed and not notarized by Apple, so macOS may show a confirmation prompt the first time. Go to System Settings > Privacy & Security, click "Open Anyway" near the bottom, then open ShookShok again.
- **Permissions**: the setup wizard takes you to Screen Recording (required) and Accessibility (recommended). Screen Recording usually needs an app restart after you turn it on. See the [Mac guide](https://shookshok.link/guides/mac/) (Korean).
- **Updates**: the app updates itself. To upgrade through Homebrew anyway: `brew upgrade --cask --greedy shookshok`
- **Uninstall**: `brew uninstall --cask shookshok` (add `--zap` to remove settings and caches too)

Windows: `winget install 9P6TXTXNCL95 -s msstore` (Microsoft Store) · source: [djqanrudgns12/screen-ink](https://github.com/djqanrudgns12/screen-ink)

### Why a tap and not homebrew/cask?

The official `homebrew/cask` repository only accepts apps that pass Gatekeeper (Developer ID signed and notarized). ShookShok's macOS build is self-signed, so it lives in this tap.

## 버전 올리기 / Bumping the version

The cask points at the newest release that has an Apple Silicon DMG (`Shookshok_<version>_aarch64.dmg`). Some releases ship Windows builds only; for those, leave the cask alone.

### 자동 / Automatic

[`bump-shookshok.yml`](.github/workflows/bump-shookshok.yml) runs every 6 hours (and from **Actions › Bump shookshok › Run workflow**). When `brew livecheck` finds a newer release with an Apple Silicon DMG, it sets `version` and `sha256` (the GitHub asset digest of the DMG), runs `brew style`, `brew audit --cask --strict --online` and `brew fetch` (checksum), and opens a pull request `shookshok <version>` to review and merge. Releases without a DMG are skipped. The version check runs on Linux; the macOS job, which can wait a long time for a runner, starts only when there is a bump to make or something to validate. A manual run with **dry_run** checks without opening anything; pull requests that touch the cask get the same checks.

- One-time setting: **Settings › Actions › General › Workflow permissions › Allow GitHub Actions to create and approve pull requests** must be on, or the run fails at the last step.
- If a `bump-shookshok-<version>` branch already exists (for example a closed pull request), the workflow leaves it alone. Delete the branch to let it try again.
- GitHub pauses scheduled workflows after 60 days without repository activity and emails the owner first. Run the workflow once by hand to switch it back on.

Pull requests opened by GitHub Actions do not start other workflows, so the checks are listed in the pull request body with a link to the run.

### 직접 / By hand

1. Check for a newer DMG:

   ```bash
   brew livecheck djqanrudgns12/tap/shookshok
   ```

2. Update `version` and `sha256` in [`Casks/shookshok.rb`](Casks/shookshok.rb). The hash is the `sha256:` digest GitHub shows for the DMG asset, or:

   ```bash
   gh release view v<version> -R djqanrudgns12/screen-ink --json assets --jq '.assets[] | select(.name|endswith("_aarch64.dmg")) | .digest'
   ```

   `brew bump-cask-pr --version <version> djqanrudgns12/tap/shookshok` does both and opens a pull request against this tap.

3. Check before pushing:

   ```bash
   brew audit --cask --strict djqanrudgns12/tap/shookshok
   brew style djqanrudgns12/tap
   ```
