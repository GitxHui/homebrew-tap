cask "iring" do
  version "0.1.0-beta.7"
  sha256 "2eb6a34740b62baf6ca05d9b3abdf36bda26b7babd888210295c5c26f2361653"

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
