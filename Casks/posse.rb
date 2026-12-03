cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.66"
  sha256 arm:   "5af007aee4b8fba10ec95a6a9a44f5c1f64f52c3133704600b33f4aff0bc6e82",
         intel: "4e279d8e57a31f9209554fd2df459d95b529bfe34be4825e5d21d55f0a1982f9"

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
