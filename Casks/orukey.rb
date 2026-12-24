cask "orukey" do
  version "1.0.0"
  sha256 "4a9d304302d1dc00cfb840c49ef0e6dfca5213162b4ef8a0fe2739c5bda86744"

  url "https://github.com/AshikNesin/orukey/releases/download/v#{version}/OruKey-#{version}.zip"
  name "OruKey"
  desc "Turn Caps Lock into a Hyper key"
  homepage "https://github.com/AshikNesin/orukey"

  depends_on macos: ">= :ventura"

  app "OruKey.app"

  uninstall launchctl: "io.nesin.OruKey.engine",
            quit:      "io.nesin.OruKey"

  zap trash: "~/Library/Preferences/io.nesin.OruKey.plist"
end
