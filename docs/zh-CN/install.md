# 安装

[README](../../README.zh-CN.md) · [English](../install.md) · **简体中文**

在 KSU / APatch / Magisk 中刷入 Releases 里的 zip。如果仍存在 `rkp_nubia` 这类旧的硬编码模块，`customize.sh` 会以非破坏性方式将其禁用（可在管理器中重新启用），避免两个模块同时修改 `ro.product.manufacturer`。

- 如果从旧版本升级且 Zygisk native 库未改变（仅 WebUI / 脚本更新），`customize.sh` 会直接热安装到 `/data/adb/modules/rkp_mfr_auto`，并清除 KernelSU 的待处理 `update` 标记，使 WebUI 无需重启即可立即访问。
- 首次安装、Zygisk `.so` 发生变化，或此次更新需要重置旧的 Zygisk 设置时，会走普通安装流程，模块卡片会提示重启。
- 更换密钥库或切换密钥库模块后，也可以在 WebUI 中点击 **立即应用**。
- 卸载模块时会执行 `uninstall.sh`，删除 `/data/adb/rkp_mfr_auto.*` 和私有导出目录。属性会在下次重启后恢复原始值。

检查检测结果：
```sh
su -c cat /data/adb/modules/rkp_mfr_auto/last.log
```

在不修改属性的情况下测试检测：
```sh
su -c "/data/adb/ksu/bin/busybox sh /data/adb/modules/rkp_mfr_auto/post-fs-data.sh --dry-run"
```

`--dry-run` 会输出检测到的密钥库模块、检查过的所有密钥库、选中的 `map[3]` 厂商以及兼容性提示。
