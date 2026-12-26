cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.3"
  sha256 arm:   "a37a8fa4f17dab0f63ce99507a249429f66e088ef613a67a7e16f1150bf482c1",
         intel: "192686e288fa9c84122a6dd00338336db2eb514eb3ecd221dfa2dc452c9ace68"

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
