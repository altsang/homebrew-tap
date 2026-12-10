cask "uvim-fork" do
  version "1.1.2-fork.4"
  sha256 "9aa1938e481f7550caf6ac8888a14d6e06a104269f25a0e6475c840bcc111a6b"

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
