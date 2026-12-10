cask "opticcue" do
  version "2.1.0"
  sha256 "57b358a6aebe8526b1e7a9a5854b04f860179d677663bcf3e81c68411d2e41cd"

  url "https://github.com/AdityaY06/OpticCue-Releases/releases/download/v#{version}/OpticCue-#{version}.dmg"
  name "OpticCue"
  desc "Native macOS vision-overlay and automation assistant by SinOfGreed"
  homepage "https://adityay06.github.io/OpticCue-Releases/"

  app "OpticCue.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpticCue.app"]
  end
end
