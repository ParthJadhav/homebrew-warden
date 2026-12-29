cask "warden" do
  version "3.1.7"
  sha256 "2ea58362dc8b03f43dbcd67ec7cb13f29764dea8b976141534056bad5883087a"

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
