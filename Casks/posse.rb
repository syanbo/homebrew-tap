cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.82"
  sha256 arm:   "6415aa346a69ab52a3c2f2072ea3b487e7cfcfcf3afb0a0f97012379317e51fc",
         intel: "1d224d719f8f49f04ed05f8ae7269ab04f6a7e2194d1ca44ccc59dd589197ff5"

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
