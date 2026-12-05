cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.71"
  sha256 arm:   "61d393eeb7f4a26fed20afe1abd85284af0cf580961bc95024229906b5c4171a",
         intel: "554ad980f7e9a4b0c1cd7a0521a69d619dc341654ef87ebe208b57293a7c2a00"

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
