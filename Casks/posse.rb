cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.6"
  sha256 arm:   "931ea3902e8160448a463c5a16573452c20f1ebcaeea1a41580543b19df49b6e",
         intel: "e9e7c1512002f6399e00a1244c07f8fc18fa4c61501bc42e3bbf122519716c5b"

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
