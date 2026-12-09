cask "sotto" do
  version "0.2.0"
  sha256 "153d93474f1856046568d458c6b34e7edebeba3693c1ad4e5c3f46670a2b824d"

  url "https://github.com/broomva/sotto/releases/download/v#{version}/Sotto-#{version}-arm64.zip"
  name "Sotto"
  desc "Native macOS live meeting intelligence and T3 Code workspace copilot"
  homepage "https://github.com/broomva/sotto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Sotto.app"

  zap trash: [
    "~/Library/Application Support/Sotto",
    "~/Library/Preferences/tech.broomva.sotto.plist",
  ]

  caveats <<~EOS
    Sotto v#{version} is currently ad-hoc signed while Apple Developer ID notarization is pending.
    Install with --no-quarantine (or clear quarantine manually if macOS Gatekeeper blocks launch):
      xattr -dr com.apple.quarantine /Applications/Sotto.app
  EOS
end
