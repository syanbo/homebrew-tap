cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.68"
  sha256 arm:   "40dc6b7d5db768d472ea76187087c9e8e8d9bcd15c93f7ad8a625b0d87fe980a",
         intel: "5a713e11254a0a5ba41e54c0c316f6716e4d54f8217efdcc130f24b756198981"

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
