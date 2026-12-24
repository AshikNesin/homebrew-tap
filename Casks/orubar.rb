cask "orubar" do
  version "1.0.0"
  sha256 "6da66213e68f83d9a8e1447e450aa2de75b1e985b24bf6b31e659fa2dfbdc278"

  url "https://github.com/AshikNesin/orubar/releases/download/v#{version}/OruBar-#{version}.zip"
  name "OruBar"
  desc "Hide menu bar icons and open any of them from a search panel"
  homepage "https://github.com/AshikNesin/orubar"

  depends_on macos: :sequoia

  app "OruBar.app"

  uninstall quit: "io.nesin.orubar"

  zap trash: "~/Library/Preferences/io.nesin.orubar.plist"
end
