cask "dual-control" do
  version "1.1.6"
  sha256 "30978a53277be63d73680b9fea3e652fca035a46c5116e10ed46c678e6f5d76b"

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
  depends_on macos: :sonoma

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
