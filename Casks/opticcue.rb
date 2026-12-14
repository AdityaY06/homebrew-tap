cask "opticcue" do
  version "2.2.0"
  sha256 "f9bcadaba603a104aa5375fdfa5aa7f8641220379a2a365cc9e58d356274a448"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant with free AI and on-device Gemma"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
