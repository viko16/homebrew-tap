cask "blood-notes" do
  version "0.2.0"
  sha256 "12c38e2b40a07385c0c495b432ae4261b8be8572a4c67e6e184712f231a04dcf"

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
