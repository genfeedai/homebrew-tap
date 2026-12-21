cask "genfeed" do
  version "0.1.4"
  sha256 "bb210903ce39740c4601d008dac08feff431cd641dc5b55197c632a44f31fd62"

  url "https://github.com/genfeedai/genfeed.ai/releases/download/desktop-v#{version}/Genfeed-#{version}-arm64.dmg",
      verified: "github.com/genfeedai/genfeed.ai/"
  name "Genfeed"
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

  app "Genfeed.app"

  zap trash: [
    "~/Library/Application Support/Genfeed",
    "~/Library/Caches/ai.genfeed.desktop",
    "~/Library/HTTPStorages/ai.genfeed.desktop",
    "~/Library/Preferences/ai.genfeed.desktop.plist",
    "~/Library/Saved Application State/ai.genfeed.desktop.savedState",
  ]
end
