cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.10"
  sha256 arm:   "a22306763a8bfb329c258a409f4cdbfa42ab506119f39a0c5c50b2d01f923636",
         intel: "dc3910b2bff020dd203dcb26b857ccb965672bb009d3c6ad9da8e99022ffcc03"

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
