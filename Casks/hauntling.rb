cask "hauntling" do
  version "0.2.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/gloomco/homebrew-tap/releases/download/hauntling-#{version}/Hauntling-#{version}.zip"
  name "Hauntling"
  desc "Launcher and app switcher"
  homepage "https://hauntling.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hauntling.app"

  # Hauntling is not notarized by Apple, so macOS would refuse to open it with this mark.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Hauntling.app"]
  end

  uninstall quit: "dev.gloomco.hauntling"

  zap trash: [
    "~/Library/Application Support/dev.gloomco.hauntling",
    "~/Library/Caches/dev.gloomco.hauntling",
  ]
end
