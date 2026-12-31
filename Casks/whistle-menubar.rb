cask "whistle-menubar" do
  version "0.4.1"
  sha256 "062c49887c0b0d515af18955c5cb94079e718e74b0dfd8988edf3156221dd336"

  url "https://github.com/viko16/whistle-menubar/releases/download/v#{version}/whistle-menubar-v#{version}-macos-ARM64.zip"
  name "Whistle Menubar"
  desc "Menu bar controls for a local Whistle proxy"
  homepage "https://github.com/viko16/whistle-menubar"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "whistle-menubar.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{appdir}}/whistle-menubar.app"]
  end

  uninstall quit: "com.viko16.whistle-menubar"
end
