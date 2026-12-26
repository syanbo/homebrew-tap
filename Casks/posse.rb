cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.2"
  sha256 arm:   "a0e6898f37cc8306dfad2eac257783c5db3429f01007c0a082e7958c67362e3d",
         intel: "a537c0e43274c48c3b09887b543d1bbcd3dbfeb3b5be08809bf239634f4658a4"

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
