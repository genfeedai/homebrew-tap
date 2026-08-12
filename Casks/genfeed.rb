cask "genfeed" do
  version "0.1.1"
  sha256 "518dc7f851f26b6cc4485602a0012eabc426adb7bf3b3084c0fb3a8d9673735b"

  url "https://github.com/genfeedai/genfeed.ai/releases/download/desktop-v#{version}/GenFeed-#{version}-arm64.dmg",
      verified: "github.com/genfeedai/genfeed.ai/"
  name "GenFeed"
  desc "AI content studio: generate, review, schedule, and publish from one workspace"
  homepage "https://genfeed.ai/"

  # The desktop release tag is published with make_latest:false so a desktop
  # build never displaces the product release, which makes :github_latest
  # structurally unable to see it. Match the desktop tag series instead.
  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # electron-updater installs its own updates in the background; without this
  # Homebrew reports the self-updated app as an outdated cask forever.
  auto_updates true

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "GenFeed.app"

  zap trash: [
    "~/Library/Application Support/GenFeed",
    "~/Library/Caches/ai.genfeed.desktop",
    "~/Library/HTTPStorages/ai.genfeed.desktop",
    "~/Library/Preferences/ai.genfeed.desktop.plist",
    "~/Library/Saved Application State/ai.genfeed.desktop.savedState",
  ]
end
