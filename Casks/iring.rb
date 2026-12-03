cask "iring" do
  version "0.1.0-beta.6"
  sha256 "c1473829eb1e9b0770ae22851d444cafd4d1ac97e271b3e327923c3cf04ac15c"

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
