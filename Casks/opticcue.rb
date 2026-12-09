cask "opticcue" do
  version "1.0.0"
  sha256 "b984c30cc2ce6c52b3a783d0dfbe5c44782acb47efc7b8fbbb0e1df5dd2161cc"

  url "https://github.com/AdityaY06/OpticCue/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay study assistant by SinOfGreed"
  homepage "https://github.com/AdityaY06/OpticCue"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
