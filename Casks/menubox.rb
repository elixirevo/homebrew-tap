cask "menubox" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.9"
  sha256 arm:   "04bf8795911b2b2602aa30290ffdc0c560d88f6f8b2d62d1a76487a345306b36",
         intel: "31a72675ea561299293387eb38de4cec11e5163645a23536971a300c8f361d63"

  url "https://github.com/elixirevo/menubox/releases/download/v1.5.9/MenuBox-#{version}-#{arch}.dmg"
  name "MenuBox"
  desc "Menu bar utility for hiding and opening status bar apps"
  homepage "https://github.com/elixirevo/menubox"

  depends_on macos: :ventura

  app "MenuBox.app"

  uninstall quit: "com.elixirevo.MenuBox"

  zap trash: [
    "~/Library/Application Support/MenuBox",
    "~/Library/Preferences/com.elixirevo.MenuBox.plist",
    "~/Library/Preferences/com.elixirevo.StatusBox.plist",
  ]
end
