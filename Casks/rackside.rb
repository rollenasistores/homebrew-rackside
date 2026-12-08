cask "rackside" do
  version "0.1.1"
  sha256 "b5fed5dcccfd0e4edd16f1920d4083177d8486ed8540354312ce1d0c2b866262"

  url "https://github.com/rollenasistores/rackside/releases/download/v#{version}/Rackside.dmg"
  name "Rackside"
  desc "Manage Linux servers over SSH"
  homepage "https://rackside.cloud/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Rackside.app"

  # Rackside is not notarized by Apple yet. Clearing the quarantine flag lets it
  # open the first time without a trip to System Settings.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rackside.app"]
  end

  zap trash: [
    "~/Library/Application Support/Rackside",
    "~/Library/Caches/app.rackside.Rackside",
    "~/Library/HTTPStorages/app.rackside.Rackside",
    "~/Library/Preferences/app.rackside.Rackside.plist",
  ]
end
