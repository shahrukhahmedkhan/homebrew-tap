cask "dual-control" do
  version "1.1.9"
  sha256 "c04c4e2d594ee8c1b8b0d67b3f5a0d9b8cc9f2b6c93e8696dc6d9142c00b6699"

  url "https://github.com/shahrukhahmedkhan/dual-control/releases/download/v#{version}/DualControl-#{version}.dmg"
  name "Dual Control"
  desc "Runs an AI assistant's commands as a separate, sandboxed user"
  homepage "https://github.com/shahrukhahmedkhan/dual-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "DualControl.app"

  uninstall quit: "dev.dualcontrol.app"

  zap trash: [
    "~/Library/Application Support/DualControl",
    "~/Library/Caches/dev.dualcontrol.app",
    "~/Library/HTTPStorages/dev.dualcontrol.app",
    "~/Library/Preferences/dev.dualcontrol.app.plist",
    "~/Library/Saved Application State/dev.dualcontrol.app.savedState",
  ]

  caveats <<~EOS
    Before `brew uninstall`, open Dual Control and choose Setup… ▸ Uninstall…
    It removes the claude-agent user, its permissions and the work area, which brew does not touch.
  EOS
end
