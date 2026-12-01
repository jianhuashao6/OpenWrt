# 配置目录说明

本目录仅保留 **lede-master + X86_64** 相关文件。

## 文件

| 路径 | 说明 |
|------|------|
| [`lede-master/config`](lede-master/config) | OpenWrt `.config`。若文件过小（占位），构建时自动从 [cs-star 备用源](https://raw.githubusercontent.com/cs-star/OpenWrt/main/config/lede-master/config) 拉取完整配置。 |
| [`lede-master/diy-part1.sh`](lede-master/diy-part1.sh) | feeds 更新前：克隆 Argon，清理其它主题目录。 |
| [`lede-master/diy-part2.sh`](lede-master/diy-part2.sh) | feeds 更新后：强制 Argon、默认 IP `192.168.100.253`、根分区 **1G**、剔除 geoview/v2ray-plugin。 |

## 自定义

1. 本地 `make menuconfig` 生成 `.config` 后覆盖 `lede-master/config`（需大于约 10KB）。
2. 修改 IP / 分区：编辑 `diy-part2.sh` 顶部的 `DEFAULT_IP`、`ROOTFS_PARTSIZE`。
3. 添加插件：在 `diy-part1.sh` 中 `git clone` 到 `package/`，并在 `.config` 中启用对应 `CONFIG_PACKAGE_xxx=y`。

## 仓库

https://github.com/jianhuashao6/OpenWrt
