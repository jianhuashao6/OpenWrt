# config

| 文件 | 说明 |
|------|------|
| `lede-master/config` | `.config`；&lt;10KB 时从 [cs-star](https://raw.githubusercontent.com/cs-star/OpenWrt/main/config/lede-master/config) 拉取 |
| `lede-master/diy-part1.sh` | Argon 克隆/更新 |
| `lede-master/diy-part2.sh` | IP `192.168.100.253`、根分区 1G、仅 Argon、剔 geoview/v2ray-plugin |

自定义：`make menuconfig` 覆盖 `config`（需 &gt;10KB）；改 IP/分区改 `diy-part2.sh` 顶部变量。
