cask "blood-notes" do
  version "0.1.1"
  sha256 "b4e63b44812e47aa1fe412e45c4c4a1ecec376343d7acda0fd995939dac7d979"

  url "https://github.com/viko16/blood-notes/releases/download/v#{version}/Blood-Notes-macOS-arm64.zip"
  name "Blood Notes"
  desc "Floating Markdown editor for quick notes"
  homepage "https://github.com/viko16/blood-notes"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Blood Notes.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{appdir}}/Blood Notes.app"]
  end

  uninstall quit: "app.bloodnotes.editor"
end
