cask "orucommand" do
  version "0.0.1"
  sha256 "03db99d980013a75c43c290f5da89cabf5cac87d7b15c0789f69c1fb250c2e96"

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
