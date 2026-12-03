# Homebrew Cask for Companion Capture (tray capture client for CI-Server)
cask "companion-capture" do
  version "0.2.0-alpha.10"

  on_arm do
    sha256 "53142b7f5bbbebf4e9683bf00ea212cdc072b8c8e1eb6cf838cfe6091ee63b96"

    url "https://github.com/companionintelligence/CI-Capture/releases/download/v#{version}/Companion.Capture_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "6b1e775eedf688115d01e86955a927e43b0d3ed267d0d6a91c0fdb18bf00876c"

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
