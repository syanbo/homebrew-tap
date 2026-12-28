cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.5"
  sha256 arm:   "cc09d55fcfd710eeeea67459256da35956de05f106ffb3f219bfb38564cb0600",
         intel: "0e347cb0b3aa7dab5c786190168162c632ec77edd3d541f98d395b08b58155c6"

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
