cask "shookshok" do
  version "2.0.10"
  sha256 "1164e2539a55198af861282ccfa14d96d4a1173aad58fda3cf4986315970c7fa"

  url "https://github.com/djqanrudgns12/screen-ink/releases/download/v#{version}/Shookshok_#{version}_aarch64.dmg"
  name "ShookShok"
  name "슉쇽"
  desc "Screen annotation, smart capture, live zoom and recording tool"
  homepage "https://shookshok.link/"

  # Some releases ship Windows builds only, so find the newest release that
  # has an Apple Silicon DMG instead of trusting the latest tag.
  # To bump: set `version`, then `sha256` to the DMG's digest (see README.md).
  livecheck do
    url :url
    regex(/^Shookshok[._-]v?(\d+(?:\.\d+)+)[._-]aarch64\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Shookshok.app"

  zap trash: [
    "~/Library/Application Support/Shookshok",
    "~/Library/Caches/com.ssamuniverse.shookshok",
    "~/Library/LaunchAgents/Shookshok.plist",
    "~/Library/Logs/com.ssamuniverse.shookshok",
    "~/Library/WebKit/com.ssamuniverse.shookshok",
  ]

  caveats <<~EOS
    ShookShok is self-signed and not notarized by Apple, so macOS may show a
    confirmation prompt the first time you open it. If it does, go to
    System Settings > Privacy & Security and click "Open Anyway" near the
    bottom, then open ShookShok again.

    On first launch the setup wizard takes you to two permissions:
      - Screen Recording (required): capture, recording, annotation and live zoom.
        Restart ShookShok after turning it on.
      - Accessibility (recommended): recognizing buttons and tables under the
        cursor, scroll capture and global shortcuts.

    슉쇽은 Apple 공증을 받지 않은 자체 서명 앱이라 처음 열 때 확인 창이 뜰 수 있습니다.
    시스템 설정 › 개인정보 보호 및 보안 아래쪽에서 열기를 허용한 뒤 다시 실행하세요.
    시작 마법사가 화면 기록(필수)·손쉬운 사용(권장) 권한 화면으로 안내합니다.
    화면 기록은 스위치를 켠 뒤 앱을 다시 시작해야 반영되는 경우가 많습니다.

    Guide / 안내: https://shookshok.link/guides/mac/
  EOS
end
