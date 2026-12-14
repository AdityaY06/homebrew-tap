cask "opticcue" do
  version "2.3.0"
  sha256 "9ced479bd437cb3f627bc9ef801aa6bb5ec8805a105fc2fed71cd38481a13ad9"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant with free AI and on-device Gemma"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
