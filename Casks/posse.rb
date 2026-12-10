cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.79"
  sha256 arm:   "5d92dce49532d4b8bee9c68695bf978a228f3af30adef1cc24db47216a36181d",
         intel: "21a566827453f2206c2c376ceaf25f8acfc91645d052e0bc6e6f3332808bdbaa"

  url "https://posse.shaoyan.uk/Posse-#{version}-#{arch}.dmg"
  name "Posse"
  desc "Native terminal manager for AI coding agents"
  homepage "https://github.com/syanbo/posse"

  livecheck do
    url "https://posse.shaoyan.uk/update-darwin-#{arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Posse.app"
  binary "#{appdir}/Posse.app/Contents/MacOS/Posse", target: "posse"

  zap trash: [
    "~/.posse",
    "~/Library/Application Support/Posse",
    "~/Library/Caches/com.dengbo.posse",
    "~/Library/Preferences/com.dengbo.posse.plist",
  ]
end
