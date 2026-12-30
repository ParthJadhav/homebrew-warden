cask "warden" do
  version "3.1.8"
  sha256 "7354dedffc7371c674d1d8ddd3f301f6fda75b346d6cf337a5a9af8d84005fea"

  url "https://download.getwarden.org/Warden-#{version}.dmg"
  name "Warden"
  desc "Lock keyboard, mouse and trackpad input while the screen stays visible"
  homepage "https://www.getwarden.org/"

  livecheck do
    skip "Warden releases are published through the appcast and Homebrew tap update workflow."
  end

  auto_updates true
  # Symbol form means "this release or newer"; the ">= :sequoia"
  # string form is deprecated in Homebrew 6 and warns on every
  # install, becoming an error in a future release.
  depends_on macos: :sequoia

  app "Warden.app"

  zap trash: [
    "~/Library/Application Support/com.pjadhav.Warden",
    "~/Library/Caches/com.pjadhav.Warden",
    "~/Library/Preferences/com.pjadhav.Warden.plist",
  ]
end
