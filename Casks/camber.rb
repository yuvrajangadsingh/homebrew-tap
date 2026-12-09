cask "camber" do
  arch arm: "arm64", intel: "x64"

  version "0.6.6"
  sha256 arm:   "f201766fd246d8e725423d50fcea06e0fc22d7e2042d601156e02cd7ed03472c",
         intel: "d86f53e9217d287e0e0c0b050e910850088eb647d2b29052fd706275a4a97122"

  url "https://github.com/yuvrajangadsingh/camber/releases/download/v#{version}/camber-#{version}-#{arch}.dmg"
  name "camber"
  desc "Open-source Arc-style browser with sidebar, spaces and Arc import"
  homepage "https://www.yuvrajangadsingh.com/camber"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "camber.app"

  # Ad-hoc signed and not notarized: without this, Gatekeeper blocks the
  # first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/camber.app"]
  end

  zap trash: [
    "~/Library/Application Support/camber",
    "~/Library/Preferences/com.camber.browser.plist",
  ]
end
