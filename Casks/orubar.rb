cask "orubar" do
  version "1.0.2"
  sha256 "a461018283aea0ffa13eab89e26b6ce7a94a22dff197dc62012959abff33ea69"

  url "https://github.com/AshikNesin/orubar/releases/download/v#{version}/OruBar-#{version}.zip"
  name "OruBar"
  desc "Hide menu bar icons and open any of them from a search panel"
  homepage "https://github.com/AshikNesin/orubar"

  depends_on macos: :sequoia

  app "OruBar.app"

  uninstall quit: "io.nesin.orubar"

  zap trash: "~/Library/Preferences/io.nesin.orubar.plist"
end
