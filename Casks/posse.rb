cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.11"
  sha256 arm:   "445d50291b06d7afbecac3518f864c1f6cbf131ae39dffc9a83896ed60242313",
         intel: "ed66a23da911f3f7f882320cadf12eda272fe9509398f92a11881ac8d9703d8b"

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
