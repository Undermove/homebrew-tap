cask "meridian" do
  version "1.11.9"
  sha256 "d97f19917d6191f40f825da014b0205f12a7dbc7cf74888b0b9fd6fca7c0d469"

  url "https://github.com/Undermove/meridian-browser/releases/download/v#{version}/Meridian-#{version}-mac-arm64.dmg"
  name "Meridian"
  desc "Chromium-based browser with vertical tabs, spaces and split view"
  homepage "https://meridianbrowser.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Meridian.app"

  zap trash: [
    "~/Library/Application Support/Meridian Browser",
    "~/Library/Application Support/Meridian",
    "~/Library/Caches/dev.meridian.browser",
    "~/Library/Caches/Meridian Browser",
    "~/Library/HTTPStorages/dev.meridian.browser",
    "~/Library/Preferences/dev.meridian.browser.plist",
    "~/Library/Saved Application State/dev.meridian.browser.savedState",
  ]
end
