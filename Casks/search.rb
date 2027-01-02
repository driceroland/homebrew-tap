cask "search" do
  arch arm: "", intel: "-Intel"

  version "1.0.32"
  sha256 arm:   "1c4ca1b69bdcd249a61d142c880064af4be73e1a88060c1bafcef6403d78efc5",
         intel: "4d7783b73e514089a60683455b3616a34340b73889d121a67f2a38350db542af"

  url "https://github.com/driceroland/Search/releases/download/v#{version}/Search#{arch}.dmg"
  name "Search"
  desc "Browser with nothing in the way"
  homepage "https://officecommun.com/search"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Search.app"

  zap trash: [
    "~/Library/Application Support/Search",
    "~/Library/Caches/com.officecommun.search",
    "~/Library/HTTPStorages/com.officecommun.search",
    "~/Library/HTTPStorages/com.officecommun.search.binarycookies",
    "~/Library/Preferences/com.officecommun.search.plist",
    "~/Library/WebKit/com.officecommun.search",
  ]
end
