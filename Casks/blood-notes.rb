cask "blood-notes" do
  version "0.2.1"
  sha256 "e808da8813334e805dca79985a8b4a4bff09ecde0606696b69fef9a59249d26c"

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
