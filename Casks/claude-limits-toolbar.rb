cask "claude-limits-toolbar" do
  version "0.1.0"
  sha256 "22532df03e919dcfbbbee26b608e0e8b63884d4c46a0e835c6af74a215691365"

  url "https://github.com/trevor-scheer/claude-limits-toolbar/releases/download/v#{version}/Claude-Limits-#{version}-arm64.zip"
  name "Claude Limits"
  desc "Menu bar app showing Claude usage limits"
  homepage "https://github.com/trevor-scheer/claude-limits-toolbar"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Claude Limits.app"

  # Release artifact is unsigned; clear the quarantine bit so Gatekeeper allows it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Claude Limits.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.trevorscheer.claude-limits-toolbar.plist",
  ]
end
