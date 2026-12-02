cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.63"
  sha256 arm:   "1d2dcb43d96e32568c70fe765f322d73cae2d13d3cebcec184bed13f4201a5fc",
         intel: "f1c4ac5e115f3c36d84d5021221c319945bf922328f08f7b1c29895e28de8cc2"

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
