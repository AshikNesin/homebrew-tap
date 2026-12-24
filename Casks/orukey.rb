cask "orukey" do
  version "1.0.1"
  sha256 "0c0a6519539d265a66205ccb4149d0b647a09eb2a845b4fdc1db198c93cef560"

  url "https://github.com/AshikNesin/orukey/releases/download/v#{version}/OruKey-#{version}.zip"
  name "OruKey"
  desc "Turn Caps Lock into a Hyper key"
  homepage "https://github.com/AshikNesin/orukey"

  depends_on macos: :ventura

  app "OruKey.app"

  uninstall launchctl: "io.nesin.OruKey.engine",
            quit:      "io.nesin.OruKey"

  zap trash: "~/Library/Preferences/io.nesin.OruKey.plist"
end
