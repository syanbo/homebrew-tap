cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.78"
  sha256 arm:   "29e8cef7c44c7d5306d81dac132f44089c67efd049aad80c2de4b5d96a18efdd",
         intel: "e15c56e8c62bfc20b99fcd4c9cac0e56eb59b45e4dbd9dbffbc6568ebd07e064"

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
