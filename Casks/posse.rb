cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.65"
  sha256 arm:   "c470e237c068d39a59820c2d7a54de816427122be6091a44db3c51aff3d23fae",
         intel: "7973757908eaebecfec4387bed12ea020b2e1f67429a911bc3e5bdfe9930179c"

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
