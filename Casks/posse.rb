cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.88"
  sha256 arm:   "afa738807b98530c6e8b32bc56334526ec45f2f9524d10ead945cb0d4e5c1736",
         intel: "f023bc4ade3cd86e56444a62c8500805f31ab0f45935f68475b5b1380536ff61"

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
