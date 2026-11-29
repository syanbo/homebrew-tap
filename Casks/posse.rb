cask "posse" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.59"
  sha256 arm:   "882090eac4f18201740203666c62ec56cbfd436de531fe167076290c4c31dfcb",
         intel: "9498c7ffafb85cad33b7c7f2f7576d71739d951a9d7a65916f81ad6c33c1d121"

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
