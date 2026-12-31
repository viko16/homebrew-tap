# viko16 的 Homebrew Tap

以下应用均需 Apple Silicon Mac。Blood Notes 需要 macOS 15 或更高版本，其他应用需要 macOS 14 或更高版本。

| 应用 | 安装命令 |
| --- | --- |
| [Agent WebKit](https://github.com/viko16/agent-webkit)（含 `awb` 命令） | `brew install --cask viko16/tap/agent-webkit` |
| [Blood Notes](https://github.com/viko16/blood-notes)（浮动 Markdown 编辑器） | `brew install --cask viko16/tap/blood-notes` |
| [Whistle Menubar](https://github.com/viko16/whistle-menubar)（需先配置本机 Whistle） | `brew install --cask viko16/tap/whistle-menubar` |

安装、重装或升级上述任一应用时，Homebrew 会移除该应用的 `com.apple.quarantine` 属性，跳过 macOS 首次打开时的隔离检查，请仅在信任应用来源时安装。

Blood Notes 使用临时签名，未经 Apple 公证。

更新已安装的应用可运行 `brew update`，再运行 `brew upgrade --cask <应用名>`。卸载使用 `brew uninstall --cask <应用名>`。
