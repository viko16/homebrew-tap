# 维护 Cask

新增、改名、移除 Cask 或上游发布附件变化时，先从 `Casks/*.rb` 列出全部预期项，再逐项核对以下入口，按需同步并清理失效条目。

- `README.md` 的系统要求和安装命令与 Cask 一致。
- 检查 `.github/workflows/install.yml` 中的实际命令，确认各项是否覆盖安装、启动、卸载和残留检查，指出缺项。
- `.github/scripts/update_casks.py` 中的 `update_cask` 调用与预期清单一一对应。按 Cask 的下载 URL 核对上游仓库和附件名，注意大小写和文件名是否含版本标签。

## 验证自动更新

1. 在隔离副本中，对清单内受影响的每个 Cask，用旧版本号和不同的 `sha256` 模拟旧版。按 `.github/workflows/update.yml` 的检查步骤运行原脚本 `python3 .github/scripts/update_casks.py`。
2. 对照预期清单逐项核对日志中的仓库和标签。确认每个模拟旧版的文件都已写回，`version` 对应上游最新正式版标签，`sha256` 与下载 URL 指向的发布附件摘要一致。
3. 以首次写回结果为准，再运行同一命令，确认日志仍覆盖全部预期项且文件无新变化。
