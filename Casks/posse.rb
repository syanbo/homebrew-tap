cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.85"
  sha256 arm:   "0c7055bd9f51d81d728bc8bd971d58baeb98df70dd6e128ec5c2b50e50476f2a",
         intel: "451211cbce5c2a5d279bc8cb481c0e78c8ca666b1b1fb95a2564f16e407ebf4b"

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
