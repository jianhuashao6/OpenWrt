# 配置说明

仅 **lede-master + X86_64**。

| 文件 | 作用 |
|------|------|
| [`lede-master/config`](lede-master/config) | `.config`；过小则构建时从 [cs-star 备用源](https://raw.githubusercontent.com/cs-star/OpenWrt/main/config/lede-master/config) 拉取 |
| [`lede-master/diy-part1.sh`](lede-master/diy-part1.sh) | feeds 前：Argon 克隆/更新，删其它主题 |
| [`lede-master/diy-part2.sh`](lede-master/diy-part2.sh) | feeds 后：IP、1G 根分区、仅 Argon、剔 geoview/v2ray-plugin |

## 强制默认值（diy-part2）

```bash
DEFAULT_IP="192.168.100.253"
ROOTFS_PARTSIZE="1024"
```

| 项 | 值 |
|----|-----|
| LAN IP | `192.168.100.253` |
| 根分区 | 1024 MB |
| 主题 | 仅 Argon |
| 登录 | `root` / `password` |

仓库：https://github.com/jianhuashao6/OpenWrt
