cask "orubar" do
  version "1.0.1"
  sha256 "988739ee2e2d267749354c2f2f5ec0034fe54554b11b47b3ec12f0080b7024c6"

  url "https://github.com/AshikNesin/orubar/releases/download/v#{version}/OruBar-#{version}.zip"
  name "OruBar"
  desc "Hide menu bar icons and open any of them from a search panel"
  homepage "https://github.com/AshikNesin/orubar"

  depends_on macos: :sequoia

  app "OruBar.app"

  uninstall quit: "io.nesin.orubar"

  zap trash: "~/Library/Preferences/io.nesin.orubar.plist"
end
