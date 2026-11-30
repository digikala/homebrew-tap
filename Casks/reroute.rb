cask "reroute" do
  version "0.1.1-beta"
  sha256 "854193174705842a4044207245ec72a4f914f354df389122052f35e180c1b826"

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
