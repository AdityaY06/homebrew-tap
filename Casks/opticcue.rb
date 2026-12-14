cask "opticcue" do
  version "2.4.0"
  sha256 "6e4e2baeecfd27b1122da8ef16d9fe82c8dfaefb98f4cf11264617116d166906"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant with free AI and on-device Gemma"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
