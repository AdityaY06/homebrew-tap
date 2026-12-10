cask "opticcue" do
  version "2.0.0"
  sha256 "074e89082dcdfd89b3d5bd4de597f639f671d76eddbb1fd2db3c9329f28a87aa"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant by SinOfGreed"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
