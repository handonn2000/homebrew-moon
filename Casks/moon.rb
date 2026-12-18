cask "moon" do
  arch arm: "aarch64"

  version "0.2.0"
  # SHA-256 of Moon-aarch64.dmg from SHA256SUMS on the v0.2.0 GitHub Release.
  sha256 "2ae970a213d4573b98c0b0ff9ae8fc96eef8aba706a802bfebb92f2dddafaec7"

  url "https://github.com/handonn2000/moon/releases/download/v#{version}/Moon-#{arch}.dmg"
  name "Moon"
  desc "Agent-native code editor for macOS"
  homepage "https://github.com/handonn2000/moon"

  depends_on macos: ">= :catalina"
  depends_on arch: :arm64

  app "Moon.app"
  binary "#{appdir}/Moon.app/Contents/MacOS/cli", target: "moon"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Moon.app"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Moon",
    "~/Library/Caches/Moon",
    "~/Library/Caches/io.github.handonn2000.Moon",
    "~/Library/HTTPStorages/io.github.handonn2000.Moon",
    "~/Library/Logs/Moon",
    "~/Library/Preferences/io.github.handonn2000.Moon.plist",
    "~/Library/Saved Application State/io.github.handonn2000.Moon.savedState",
    "~/.config/moon",
    "~/.local/state/Moon",
  ]
end
