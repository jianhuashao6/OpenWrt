# 配置目录说明

仅保留 **lede-master + X86_64**。

| 路径 | 说明 |
|------|------|
| [`lede-master/config`](lede-master/config) | OpenWrt `.config`。若 &lt;10KB，构建时从 [cs-star 备用源](https://raw.githubusercontent.com/cs-star/OpenWrt/main/config/lede-master/config) 拉取。 |
| [`lede-master/diy-part1.sh`](lede-master/diy-part1.sh) | feeds 前：克隆/更新 Argon，清理其它主题。 |
| [`lede-master/diy-part2.sh`](lede-master/diy-part2.sh) | feeds 后：Argon 默认、IP `192.168.100.253`、根分区 **1G**、剔除 geoview/v2ray-plugin。 |

自定义：本地 `make menuconfig` 生成完整 `.config` 覆盖 `lede-master/config`（需 &gt;10KB）；改 IP/分区编辑 `diy-part2.sh` 顶部变量。

仓库：https://github.com/jianhuashao6/OpenWrt
