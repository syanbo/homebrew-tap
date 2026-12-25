cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "79f54e5fee518d96d894a67a6c96a8749aa87096eb38fd67114da24700bb33db",
         intel: "ee92915ed00882f34ea28a39dd770ec85a40e11b8e4d3ad20d27b8118045b307"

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
