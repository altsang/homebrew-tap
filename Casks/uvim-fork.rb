cask "uvim-fork" do
  version "1.1.2-fork.3"
  sha256 "ed5313faaf8957a28e72292fa5b630488c480d3c1cb81c4ef6a4763e1f19c48d"

  url "https://github.com/altsang/uvim/releases/download/v#{version}/uvim-#{version}.zip"
  name "uvim (altsang fork)"
  desc "Vim's modal editing in any app's text fields, with clipboard sync and per-app settings"
  homepage "https://github.com/altsang/uvim"

  # The fork's builds carry no Sparkle feed: Homebrew is their only updater.
  depends_on macos: :sonoma
  conflicts_with cask: "uvim"

  app "uvim.app"

  # Signed with an Apple Development certificate and not notarized, so Gatekeeper would refuse
  # the downloaded copy; this tap is the owner's own, and the build is theirs. The flag is
  # cleared on the staged copy, before `app` moves it (the move keeps its attributes).
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "uvim.app"], chdir: "."
  end

  uninstall quit: "io.github.celve.uvim"

  zap trash: [
    "~/Library/Application Support/uvim",
    "~/Library/Caches/io.github.celve.uvim",
    "~/Library/HTTPStorages/io.github.celve.uvim",
    "~/Library/HTTPStorages/io.github.celve.uvim.binarycookies",
    "~/Library/Preferences/io.github.celve.uvim.plist",
  ]
end
