cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.92"
  sha256 arm:   "7129a2a695f957e5f348bb9791e6af5b49f6842b48bc30817c56e8f507f4cfd4",
         intel: "8d5753426b0fa9c0d3771c3e70479937aad325ef3e385605a79f73105eecfa6c"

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
