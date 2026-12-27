cask "dimwatch" do
  version "0.1.1"
  sha256 "a74c8c8ab55480c17b75bc7c0ce7e55b7e2dacb5a4da0106b4333964456ca287"

  url "https://github.com/gloomco/homebrew-tap/releases/download/dimwatch-#{version}/Dimwatch-#{version}.zip"
  name "Dimwatch"
  desc "Menu bar app for AI usage limits and balances"
  homepage "https://dimwatch.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dimwatch.app"

  # Dimwatch is not notarized by Apple, so macOS would refuse to open it with this mark.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Dimwatch.app"]
  end

  uninstall quit: "dev.gloomco.dimwatch"

  zap trash: [
    "~/Library/Caches/dev.gloomco.dimwatch",
    "~/Library/HTTPStorages/dev.gloomco.dimwatch",
    "~/Library/HTTPStorages/dev.gloomco.dimwatch.binarycookies",
    "~/Library/Preferences/dev.gloomco.dimwatch.plist",
  ]
end
