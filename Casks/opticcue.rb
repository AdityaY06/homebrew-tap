cask "opticcue" do
  version "2.4.2"
  sha256 "b410f7313ae93ff069dfeae55a82d1379da097d4748b65943466f6b41721ac9a"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant with free AI and on-device Gemma"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
