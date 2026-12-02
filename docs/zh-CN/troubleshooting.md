# 故障排查

[README](../../README.zh-CN.md) · [English](../troubleshooting.md) · **简体中文**

WebUI 和健康检查（本模块卡片上的 **操作** 按钮）中的每个错误都有一个代码。点按写有 **点击查看帮助** 的错误提示、首页状态横幅中的 **帮助** 链接，或更新窗口中的 **帮助** 按钮，会打开该代码的帮助。与本模块或其 WebUI 有关的问题会打开下面对应的小节；涉及 Android 本身工作方式（远程密钥配置 RKP 密钥库）的提示会打开 Android 官方文档。所有代码也都列在这里，并附有相同的外部链接。

仍然无法解决？开启调试日志（设置 > 调试日志），重启，重现问题，点 **抓取快照**，再点 **反馈问题**：会打开预填的 GitHub 问题页面。请在那里反馈，不要在聊天中发送。

| 代码 | 范围 |
| --- | --- |
| [RKP-01 至 RKP-06](#rkp-01) | 首页状态横幅 |
| [UPD-01 至 UPD-08](#upd-01) | 更新本模块（设置 > 更新） |
| [ADD-01 至 ADD-08](#add-01) | 安装 Oh My Keymint WebUI 插件（首页 > 推荐模块） |
| [SET-01 至 SET-06](#set-01) | 保存设置、应用列表、立即应用与备份 |
| [LOG-01 至 LOG-03](#log-01) | 调试日志与反馈问题 |
| [DEV-01](#dev-01) | 开发者选项 |
| [HC-01 至 HC-08](#hc-01) | 健康检查（操作按钮） |

## 状态横幅（RKP）

### RKP-01
**无法读取模块状态。** WebUI 向模块脚本请求状态但没有得到回应。请从 root 管理器（KernelSU、APatch，或带 WebUI 应用的 Magisk）打开 WebUI，而不是普通浏览器。如果已经如此，模块文件可能已损坏：重新刷入最新压缩包并重启。

### RKP-02
**未找到 Zygisk 后端。** 本模块按应用生效的部分（为 Pixel 相机和列表中的应用恢复原始厂商）需要 Zygisk。请安装 ReZygisk、Zygisk Next、BreZygisk 或 NeoZygisk 之一，或在 Magisk 中开启 Zygisk，然后重启。全局厂商属性没有 Zygisk 也能生效。参见 [工作原理](how-it-works.md)。

### RKP-03
**密钥库模块已禁用。** 已安装密钥库模块（Oh My Keymint、TrickyStore、TEESimulator 等），但在 root 管理器中被关闭，因此本模块不会使用它的密钥库并等待。请启用它，重启，然后重新打开此页面。参见 [密钥库模块](keystore.md)。

更多：[禁用 Oh My Keymint 会怎样](https://github.com/qwq233/OhMyKeymint/blob/master/docs/FAQ.md#what-happens-if-i-disable-or-uninstall-omk)（Oh My Keymint 常见问题，英文）。

### RKP-04
**未找到 keybox.xml。** 支持的密钥库模块在常用位置都没有密钥库。请先在密钥库模块中导入密钥库（Oh My Keymint：其 WebUI 的密钥库标签页），然后点 **刷新**。检查的位置列在 [密钥库模块](keystore.md) 中。

更多：[怎样的密钥库才有效](https://github.com/qwq233/OhMyKeymint/blob/master/docs/FAQ.md#what-makes-a-keybox-valid)（Oh My Keymint 常见问题，英文）。

### RKP-05
**无需本模块（不是 RKP 密钥库）。** 这不是错误。你的密钥库是传统密钥库，不是远程密钥配置（RKP）密钥库，没有可供本模块匹配的厂商，因此不会修改任何内容。可以保留或卸载本模块。

打开：[远程密钥配置](https://source.android.com/docs/core/ota/modular-system/remote-key-provisioning)（Android 开源项目）。

### RKP-06
**无需本模块（没有 `map[3]` 厂商）。** 这不是错误。你的密钥库是 RKP 密钥库，但没有 `map[3]` 厂商字段，因此没有可匹配的内容，也不会修改任何内容。

打开：[远程密钥配置](https://source.android.com/docs/core/ota/modular-system/remote-key-provisioning)（Android 开源项目）。

## 更新（UPD）

### UPD-01
**下载链接被拒绝。** 更新程序只从本模块自己的 GitHub 发布页下载。链接不同说明发布列表看起来有问题。再点一次 **检查更新**；如果反复出现，请反馈。

### UPD-02
**手机上没有下载工具。** 模块自带下载工具（`bin/dl.jar`，用 Android 的 `app_process` 运行）。如果缺失，说明模块是从旧压缩包安装的：手动刷入一次最新压缩包，之后即可在 WebUI 中更新。

### UPD-03
**下载失败。** 更新窗口会显示每个下载工具的回应。通常是网络问题：没有网络、VPN、私人 DNS，或屏蔽了 `github.com` 或 `objects.githubusercontent.com` 的广告拦截器或防火墙。更新程序会自动尝试 3 次；之后请修复网络并点 **重试**。如果网络正常（其他应用和浏览器能打开 GitHub），请点 **网络正常？反馈给我们**。

### UPD-04
**下载的文件与 GitHub 公布的 SHA-256 不一致。** 文件已删除，未安装任何内容。文件在传输中损坏或被中途修改（代理、网络认证页面、网络不稳定）。请重试，最好换一个网络。如果再次出现，请反馈。

### UPD-05
**下载的文件不是本模块。** 未安装任何内容。通常是返回了网页（登录或网络认证页面）而不是压缩包。请换个网络重试；如果反复出现，请反馈。

### UPD-06
**未找到 root 管理器的安装程序。** 更新程序使用 KernelSU（`ksud`）、APatch（`apd`）或 Magisk 安装。如果都找不到，请在管理器中手动安装压缩包，并反馈你的管理器名称和版本。

### UPD-07
**安装程序失败。** 更新窗口会显示它的输出：最后几行说明了原因。常见原因：空间不足、管理器正忙而拒绝安装，或模块已被管理器标记为移除。重启后重试；如果仍然失败，请点 **反馈问题**（会附上这些输出）。

### UPD-08
**无法检查 GitHub 更新。** 没有网络，或达到了 GitHub API 的限制（未登录时每个网络每小时 60 次）。稍等一会儿再检查。

## 安装 WebUI 插件（ADD）

### ADD-01
**下载链接被拒绝。** 只会下载 Najip/OhMyKeymint-webui-addon 的最新发布。稍后再试；如果反复出现，请反馈。

### ADD-02
**手机上没有下载工具。** 同 [UPD-02](#upd-02)：手动刷入一次本模块的最新压缩包。

### ADD-03
**无法从 GitHub 读取最新发布。** 没有网络，或达到了 GitHub API 的限制。稍等一会儿再试。

### ADD-04
**最新发布中没有可安装的压缩包。** 发布可能仍在上传。稍后再试，或从 [插件的发布页](https://github.com/Najip/OhMyKeymint-webui-addon/releases) 手动安装。

### ADD-05
**下载失败。** 参见 [UPD-03](#upd-03)。

### ADD-06
**下载的文件不是该插件。** 安装前会检查其模块 ID（`omk_control`）。未安装任何内容。请重试；如果反复出现，请反馈。

### ADD-07
**未找到 root 管理器的安装程序。** 参见 [UPD-06](#upd-06)。

### ADD-08
**安装程序失败。** 未更改任何内容。重启后重试，或从 [插件的发布页](https://github.com/Najip/OhMyKeymint-webui-addon/releases) 手动安装。

## 设置（SET）

### SET-01
**无法保存设置。** 模块把设置保存在 `/data/adb/` 下的小文件中（例如 `rkp_mfr_auto.mode` 和 `rkp_mfr_auto.exclude`）。写入失败：WebUI 可能失去了 root 权限，或 `/data` 已满或只读。请确认 root 管理器仍授予 WebUI root 权限，释放一些空间后重试。

### SET-02
**无法保存模式（白名单 / 黑名单）。** 原因同 [SET-01](#set-01)。仍使用原来的模式。

### SET-03
**无法保存应用列表。** 原因同 [SET-01](#set-01)。仍使用原来的列表。

### SET-04
**无法重启所选应用。** WebUI 会强行停止这些应用并清除缓存，使其以新的厂商重新启动。请手动关闭它们（最近任务，或应用信息 > 强行停止）后再打开。

### SET-05
**立即应用失败。** 立即应用会在不重启的情况下重新设置厂商属性。提示中显示了脚本的回应。请改为重启：模块会在开机时应用所有设置。

### SET-06
**无法恢复（或创建）备份。** 提示中说明了原因：`missing`（备份已被删除）、`badname`，或 `failed`（`/data` 已满或 WebUI 失去了 root 权限）。未更改任何内容。备份位于 `/data/adb/rkp_mfr_auto_backup`。

## 调试日志（LOG）

### LOG-01
**无法导出日志。** 提示中显示了原因。通常是存储不可写：`/data` 已满，或者（复制到 `/sdcard/Download` 时）开机后尚未解锁手机。请释放空间或解锁手机后重试。

### LOG-02
**反馈问题无法收集模块信息。** 开启调试日志，重启后重试。如果仍然失败，请在 [GitHub](https://github.com/Najip/RKP-Mfr-Auto-Match/issues/new/choose) 手动新建问题并描述经过。

### LOG-03
**无法复制日志。** 你的 WebUI 不允许使用剪贴板。日志文件是 `/data/adb/rkp_mfr_auto.log`。

## 开发者选项（DEV）

### DEV-01
**无法将日志保存到 Download。** 提示中显示了原因。开机后先解锁一次手机（在此之前共享存储尚未就绪），并确认有可用空间，然后重试。

## 健康检查（HC）

本模块卡片上的 **操作** 按钮会运行一次简短检查，每秒显示一行：✅ 通过，⚠️ 可用但值得留意，❌ 失败（附代码），➖ 未使用或仅供参考。最后一项检查完成 10 秒后屏幕会自动关闭。它读取与 WebUI 相同的状态，不会更改任何内容。

### HC-01
**没有 Zygisk 后端。** 同 [RKP-02](#rkp-02)。

### HC-02
**本模块的 Zygisk 库缺失**（`zygisk/arm64-v8a.so`、`zygisk/armeabi-v7a.so`）。模块没有完整安装。请重新刷入最新压缩包并重启。

### HC-03
**密钥库模块已关闭。** 同 [RKP-03](#rkp-03)。

### HC-04
**未找到密钥库模块。** 本模块读取 Oh My Keymint、TrickyStore（及其分支）或 TEESimulator 的密钥库。请先安装其中之一。参见 [密钥库模块](keystore.md)。

### HC-05
**密钥库模块中没有密钥库。** 同 [RKP-04](#rkp-04)。

### HC-06
**厂商属性与密钥库不一致。** 该行显示了哪个属性是什么值。在 WebUI 中点 **立即应用**，或重启。如果再次出现，说明另一个模块在本模块之后设置了相同的属性：健康检查和 WebUI 的兼容性卡片会列出它。

### HC-07
**内置下载工具缺失。** 同 [UPD-02](#upd-02)。

### HC-08
**模块文件缺失。** 该行列出了缺失的文件。请重新刷入最新压缩包。
