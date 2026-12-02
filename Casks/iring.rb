cask "iring" do
  version "0.1.0-beta.5"
  sha256 "372972a0510acc3b511c83bca2e848a82a65750ba9b5eb582dcd5b8bd5f65cbc"

  url "https://github.com/GitxHui/iRing/releases/download/v#{version}/iRing-v#{version}-macOS-arm64.dmg"
  name "iRing"
  desc "Radial app switcher and window manager"
  homepage "https://github.com/GitxHui/iRing"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "iRing.app"

  caveats <<~EOS
    iRing is a public beta and this build is not notarized.
    Read the first-launch notes at https://github.com/GitxHui/iRing/releases/tag/v#{version}.
    Enable iRing in System Settings > Privacy & Security > Accessibility.
  EOS
end
