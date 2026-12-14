#!/bin/bash
# feeds 前：Argon + 删其它主题
set -eu
log(){ printf '[diy-part1] %s\n' "$*"; }
die(){ printf '[diy-part1] ERROR: %s\n' "$*" >&2; exit 1; }
[ -f include/toplevel.mk ] || die "请在源码根目录执行"

pull(){
  local d=$1 u=$2 r=${3:-0}
  if [ -d "$d/.git" ]; then git -C "$d" pull --ff-only --depth=1 2>/dev/null || true; return; fi
  rm -rf "$d"
  git clone --depth=1 "$u" "$d" && return
  rm -rf "$d"; [ "$r" = 1 ] && die "clone 失败 $u" || true
}

pull package/luci-theme-argon https://github.com/jerrykuku/luci-theme-argon.git 1
[ -f package/luci-theme-argon/Makefile ] || die "argon 无 Makefile"
pull package/luci-app-argon-config https://github.com/jerrykuku/luci-app-argon-config.git 0

for t in bootstrap design material openwrt openwrt-2020 netgear pink purple; do
  find package -type d -name "luci-theme-$t" -exec rm -rf {} + 2>/dev/null || true
done
log done
