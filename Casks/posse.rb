cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.98"
  sha256 arm:   "bfb49504c7d42f7188c931ef3c5df2fffa8e22d07044bf405c523edc2587634f",
         intel: "6a31a98a37cad8a602499cb35a23f05f9d9281088be6d1e8a7edd0e7342bfc31"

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
