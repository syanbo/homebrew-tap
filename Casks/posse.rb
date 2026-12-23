cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.97"
  sha256 arm:   "3d5348203c76eabcc6804407413c192de74184ea9a010ba404b33fb95ec309d8",
         intel: "a41ff8e1975b56073b4f5d41f02a6ed06ef1687cb4f9565706fa1dfc06d9d574"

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
