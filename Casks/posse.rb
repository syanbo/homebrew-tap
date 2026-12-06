cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.73"
  sha256 arm:   "5a3cd1528dfa96b84315d5148e77b346c362d43f5a914e4d8daa209859f1ce29",
         intel: "49550d01254eba1f99962c3a86bf333f85399a51f693d38ec5b60fa72f2fc117"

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
