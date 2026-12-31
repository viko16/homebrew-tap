cask "blood-notes" do
  version "0.1.0"
  sha256 "468f161f077802f3368f829b19d5b26f6a0711e5192fcb9ec0c56863ba705f73"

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
