cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.12"
  sha256 arm:   "abb868ebf74a535d49e519a1881dda403b93a4362bf1d7dc1e52e7c367c69ddb",
         intel: "cdb6fb8c935e2085fcd5fc0c11512a23d6673d1a9affa2b33deb22591166e310"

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
