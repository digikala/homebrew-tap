cask "reroute" do
  version "0.1.0"
  sha256 "14d019f887baaa622f29fa7bc81626516851e3e3345f58568fe5968798274588"

  url "https://github.com/digikala/reroute/releases/download/v#{version}/Reroute-#{version}-arm64.dmg"
  name "Reroute"
  desc "HTTP(S) debugging proxy: capture, mock, redirect, script and expose an app's traffic"
  homepage "https://digikala.github.io/reroute/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Reroute.app"
  # The terminal UI ships inside the app; `reroute` on the PATH is what `install cli` in the app would link.
  binary "#{appdir}/Reroute.app/Contents/MacOS/reroute-tui", target: "reroute"

  zap trash: [
    "~/Library/Application Support/Reroute",
    "~/Library/Saved Application State/com.reroute.desktop.savedState",
  ]

  caveats do
    <<~EOS
      Reroute is not notarized. If macOS says it is damaged, install with
        brew install --cask --no-quarantine digikala/reroute/reroute
      or run once:
        xattr -dr com.apple.quarantine #{appdir}/Reroute.app
    EOS
  end
end
