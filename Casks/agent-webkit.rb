cask "agent-webkit" do
  version "0.2.7"
  sha256 "3e24403eab6d1663820f7aba2d3bae881aa7251e5e42f4439bc29e20d83cef8d"

  url "https://github.com/viko16/agent-webkit/releases/download/v#{version}/AgentWebKit-v#{version}-macos-arm64.zip"
  name "Agent WebKit"
  desc "Native browser for local AI agents"
  homepage "https://github.com/viko16/agent-webkit"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Agent WebKit.app"
  binary "#{appdir}/Agent WebKit.app/Contents/MacOS/awb"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{appdir}}/Agent WebKit.app"]
  end

  uninstall quit: "local.agent-webkit.browser"
end
