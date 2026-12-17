# Homebrew Cask for Companion Capture (tray capture client for CI-Server)
cask "companion-capture" do
  version "0.2.0-alpha.11"

  on_arm do
    sha256 "bafd5a35853d2763a01bc8a1529892ac1fd1ee769ccd7edfe11cd84d030b4bbd"

    url "https://github.com/companionintelligence/CI-Capture/releases/download/v#{version}/Companion.Capture_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "9207b9f79518e2369c2ea975471bb7f427878d97b99304862d6205a6bdc72678"

    url "https://github.com/companionintelligence/CI-Capture/releases/download/v#{version}/Companion.Capture_#{version}_x64.dmg"
  end

  name "Companion Capture"
  desc "Menu-bar capture client that sends screenshots and files to your own Companion Memory"
  homepage "https://ci.computer/download"

  depends_on :macos

  app "Companion Capture.app"

  zap trash: [
    "~/Library/Application Support/com.compint.CompanionCapture",
    "~/Library/Caches/com.compint.CompanionCapture",
    "~/Library/Preferences/com.compint.CompanionCapture.plist",
  ]
end
