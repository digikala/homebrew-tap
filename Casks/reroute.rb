cask "reroute" do
  version "0.1.5-beta"
  sha256 "436f963bfe1d37cf8addd0db1c40c89e3874c5ecfef3f4c1e9fea061dfce9612"

  url "https://github.com/digikala/reroute/releases/download/v#{version}/Reroute-#{version}-arm64.dmg"
  name "Reroute"
  desc "HTTP(S) debugging proxy: capture, mock, redirect and script an app's traffic"
  homepage "https://digikala.github.io/reroute/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Reroute.app"
  # The terminal UI ships inside the app; `reroute` on the PATH is what `install cli` in the app would link.
  binary "#{appdir}/Reroute.app/Contents/MacOS/reroute-tui", target: "reroute"

  zap trash: [
    "~/Library/Application Support/Reroute",
    "~/Library/Saved Application State/com.reroute.desktop.savedState",
  ]
end
