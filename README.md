<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="Token 用量统计器：macOS 菜单栏显示 Claude Code 与 Codex 的 5 小时用量，点开面板查看 5 小时、每周窗口和重置时间（界面示意，数值为示例）">
</p>

# Token 用量统计器

一个轻量的 macOS 菜单栏应用，用来显示 Claude Code 和 Codex 的 Token / 使用率状态。

[English version](./README.en.md)

## 项目说明

这是基于原 `Token Checker` 项目修改而来的个人改版，主要面向中文用户和自用场景。原项目使用 MIT License，原作者版权信息已保留在 [LICENSE](./LICENSE) 中。

本改版主要调整：

- 中文优先的界面与文档。
- 增加中文、英文、日文三种界面语言切换。
- 简化菜单栏显示样式。
- 使用单色 Claude / OpenAI 图标。
- 优化 Codex 查询方式，避免空闲时常驻额外子进程。

## 功能

- 在 macOS 顶部菜单栏显示 Claude Code 和 Codex 的用量百分比。
- 点击菜单栏项目后查看 5 小时窗口、每周窗口和重置时间。
- 支持手动刷新。
- 支持中文、英文、日文三种界面语言。
- Codex 查询采用临时进程：刷新时启动，读取完成后关闭，避免空闲时常驻额外子进程。

## 系统要求

| 项目 | 要求 |
| --- | --- |
| macOS | 14 Sonoma 或更高版本 |
| Swift | 5.9 或更高版本 |
| Claude Code CLI | 已执行 `claude login` |
| Codex CLI | 已执行 `codex login` |

Claude Code 或 Codex 其中一个不可用时，另一个仍可显示。

## 构建

```bash
swift build -c release
```

如果要组装为 `.app`，可以参考 `Scripts/build.sh`。注意：该脚本会清理并重建应用包，运行前请确认符合你的本地操作规则。

## 使用

先在终端完成登录：

```bash
claude login
codex login
```

然后启动应用。应用会读取 CLI 已保存的凭据：

- Claude Code：从 macOS Keychain 中读取 `Claude Code-credentials`。
- Codex：通过 `codex app-server` 读取 `account/rateLimits/read`。

点击菜单栏项目可以打开详情面板。右上角齿轮按钮可以切换界面语言。

## 卸载

```bash
killall TokenChecker
defaults delete com.token-checker.app 2>/dev/null
```

## 许可证

本项目沿用原项目的 [MIT License](./LICENSE)。原作者版权声明和 ccmeter 相关归属说明已保留。

“Anthropic”、“Claude”、“OpenAI”、“Codex” 是各自所有者的商标。本软件不是 Anthropic 或 OpenAI 的官方产品，也未获得其认可或背书。

## 致谢

感谢原 `Token Checker` 项目作者 otoham。本项目是在原项目基础上进行的个人改版。

## 免责声明

本软件按现状提供，不保证可用性、准确性或安全性。使用本软件造成的任何风险或损失由使用者自行承担。
