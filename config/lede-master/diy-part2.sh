#!/bin/bash
# feeds 后：Argon / IP / 1G / 剔坏包
set -eu
log(){ printf '[diy-part2] %s\n' "$*"; }
[ -f include/toplevel.mk ] || { echo "请在源码根目录执行" >&2; exit 1; }

SF=package/lean/default-settings/files/zzz-default-settings
CG=package/base-files/files/bin/config_generate
IP=192.168.100.253
RS=1024
TH="bootstrap design material openwrt openwrt-2020 netgear pink purple"

rm -rf feeds/helloworld/v2ray-plugin package/feeds/helloworld/v2ray-plugin \
  feeds/packages/net/geoview package/feeds/packages/geoview 2>/dev/null || true

to_argon(){
  [ -f "$1" ] || return 0
  sed -i -e 's/luci-theme-bootstrap/luci-theme-argon/g' \
    -e 's/luci-theme-design/luci-theme-argon/g' \
    -e 's/luci-theme-material/luci-theme-argon/g' \
    -e 's|/luci-static/bootstrap|/luci-static/argon|g' \
    -e 's|/luci-static/design|/luci-static/argon|g' "$1" 2>/dev/null || true
}
[ -d feeds/luci/collections ] && find feeds/luci/collections -name Makefile -type f 2>/dev/null | while read -r m; do to_argon "$m"; done || true
to_argon include/target.mk
to_argon "$SF"
[ -f "$SF" ] && grep -q luci.main.mediaurlbase "$SF" || printf "\nuci set luci.main.mediaurlbase='/luci-static/argon'\nuci commit luci\n" >> "$SF"

if [ -f .config ]; then
  grep -q CONFIG_PACKAGE_luci-theme-argon .config \
    && sed -i 's/.*CONFIG_PACKAGE_luci-theme-argon.*/CONFIG_PACKAGE_luci-theme-argon=y/' .config \
    || echo CONFIG_PACKAGE_luci-theme-argon=y >> .config
  if [ -d package/luci-app-argon-config ] || [ -d feeds/luci/applications/luci-app-argon-config ]; then
    grep -q CONFIG_PACKAGE_luci-app-argon-config .config \
      && sed -i 's/.*CONFIG_PACKAGE_luci-app-argon-config.*/CONFIG_PACKAGE_luci-app-argon-config=y/' .config \
      || echo CONFIG_PACKAGE_luci-app-argon-config=y >> .config
  fi
  for t in $TH; do
    sed -i "s/^CONFIG_PACKAGE_luci-theme-$t=[ym]/# CONFIG_PACKAGE_luci-theme-$t is not set/" .config 2>/dev/null || true
    grep -q "CONFIG_PACKAGE_luci-theme-$t" .config || echo "# CONFIG_PACKAGE_luci-theme-$t is not set" >> .config
  done
  sed -i \
    -e 's/^CONFIG_PACKAGE_luci-app-passwall_INCLUDE_V2ray_Plugin=y/# CONFIG_PACKAGE_luci-app-passwall_INCLUDE_V2ray_Plugin is not set/' \
    -e 's/^CONFIG_PACKAGE_v2ray-plugin=y/# CONFIG_PACKAGE_v2ray-plugin is not set/' \
    -e 's/^CONFIG_PACKAGE_geoview=y/# CONFIG_PACKAGE_geoview is not set/' \
    -e 's/^CONFIG_DEFAULT_luci-app-ssr-plus=y/# CONFIG_DEFAULT_luci-app-ssr-plus is not set/' .config || true
  for p in v2ray-plugin geoview; do grep -q "CONFIG_PACKAGE_$p" .config || echo "# CONFIG_PACKAGE_$p is not set" >> .config; done
  grep -q '^CONFIG_TARGET_ROOTFS_PARTSIZE=' .config \
    && sed -i "s/^CONFIG_TARGET_ROOTFS_PARTSIZE=.*/CONFIG_TARGET_ROOTFS_PARTSIZE=$RS/" .config \
    || echo "CONFIG_TARGET_ROOTFS_PARTSIZE=$RS" >> .config
fi

for t in $TH; do
  find package feeds -type d -name "luci-theme-$t" 2>/dev/null | while read -r d; do
    case $d in *argon*) continue;; esac; rm -rf "$d"
  done || true
done

BD=$(date +%Y.%m.%d)
[ -f "$SF" ] && grep -q @BUILD_DATE@ "$SF" && sed -i "s/@BUILD_DATE@/$BD/g" "$SF" || true
RF=package/base-files/files/etc/openwrt_release
if [ -f "$RF" ]; then
  grep -q '^DISTRIB_SOURCECODE=' "$RF" && sed -i "s|^DISTRIB_SOURCECODE=.*|DISTRIB_SOURCECODE='lede'|" "$RF" \
    || echo "DISTRIB_SOURCECODE='lede'" >> "$RF"
fi
for f in "$CG" "$SF"; do
  [ -f "$f" ] || continue
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/$IP/g" "$f" 2>/dev/null || true
  sed -i "s/timezone='UTC'/timezone='CST-8'/g;s/zonename='UTC'/zonename='Asia\/Shanghai'/g" "$f" 2>/dev/null || true
done
log "IP=$IP ROOTFS=${RS}MB Argon"
