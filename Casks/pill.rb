# Rendered by pill/scripts/render-homebrew-cask.sh for pill-tech/homebrew-tap
# (Casks/pill.rb); do not edit the rendered file by hand.
cask "pill" do
  version "1.0.3"
  sha256 "9ab0886588499919a78c933b57f11ff8bc51fa3832f32dc352e52d2ea09096ec"

  url "https://releases.pill.dev/v#{version}/Pill-v#{version}-macos-universal.dmg"
  name "Pill"
  desc "Self-hosted workspace where every project is its own AI hive mind"
  homepage "https://pill.dev"

  # The app updates itself (pill/desktop/src/update.rs).
  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Pill.app"

  # Quit first: the app stops its hub and lets it drain on quit.
  uninstall quit: "dev.pill.app"

  # Application Support: the app's data folder (Tauri's app_data_dir: the
  # hub, its node and logs). Caches, HTTPStorages and WebKit: the web
  # view's. Preferences and Saved Application State: AppKit's.
  zap trash: [
    "~/Library/Application Support/dev.pill.app",
    "~/Library/Caches/dev.pill.app",
    "~/Library/HTTPStorages/dev.pill.app",
    "~/Library/Preferences/dev.pill.app.plist",
    "~/Library/Saved Application State/dev.pill.app.savedState",
    "~/Library/WebKit/dev.pill.app",
  ]
end
