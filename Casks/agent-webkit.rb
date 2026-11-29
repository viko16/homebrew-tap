cask "agent-webkit" do
  version "0.2.6"
  sha256 "b8845b5b1a91514072306a74d3cd756bc8cddc8960092ac6bdce77e80e9e39b4"

  url "https://github.com/viko16/agent-webkit/releases/download/v#{version}/AgentWebKit-v#{version}-macos-arm64.zip"
  name "Agent WebKit"
  desc "Native browser for local AI agents"
  homepage "https://github.com/viko16/agent-webkit"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Agent WebKit.app"
  binary "#{appdir}/Agent WebKit.app/Contents/MacOS/awb"

  uninstall quit: "local.agent-webkit.browser"
end
