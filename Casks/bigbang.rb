cask "bigbang" do
  version "0.4.0"
  sha256 "5e9c89233081bb9ffac29746e4dc0c09b8c0238d41f0ec39ca960544fb4d780a"

  url "https://github.com/mayflies-app/big-bang/releases/download/v#{version}/BigBang-#{version}-universal.dmg"
  name "BigBang"
  desc "Process selected text with configurable AI prompts"
  homepage "https://github.com/mayflies-app/big-bang"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "BigBang.app"

  uninstall quit: "app.mayfiles.BigBang"

  zap trash: [
    "~/Library/Preferences/app.mayfiles.BigBang.plist",
    "~/Library/Saved Application State/app.mayfiles.BigBang.savedState",
  ]
end
