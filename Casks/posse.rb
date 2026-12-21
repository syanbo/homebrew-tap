cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.96"
  sha256 arm:   "abc221a2b2001a0808967990ce26a9264f9f7c163ac49e8974524f6d9da00328",
         intel: "7c0bf0b3e5c2e1f40aca6491d81c08730b007ea6bcb6197c8315d226f43f2549"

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
