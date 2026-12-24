cask "orucommand" do
  version "0.0.2"
  sha256 "04da16f68c5e40e32561e5fd373ff1096e8b31db72b02a48910be285246dd437"

  url "https://github.com/AshikNesin/orucommand/releases/download/v#{version}/OruCommand-#{version}.zip"
  name "OruCommand"
  desc "Keyboard launcher with clipboard history, emoji search and window management"
  homepage "https://github.com/AshikNesin/orucommand"

  depends_on macos: :ventura

  app "OruCommand.app"

  uninstall quit: "io.nesin.OruCommand"

  zap trash: [
    "~/Library/Application Support/OruCommand",
    "~/Library/Preferences/io.nesin.OruCommand.plist",
  ]
end
