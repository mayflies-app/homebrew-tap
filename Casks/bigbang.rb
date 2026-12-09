cask "bigbang" do
  version "0.2.3"
  sha256 "428cd19ef2ec9bcab60ff4d7506dabf37a0c1a854e5ab6ed4db4b53be600fc64"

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
