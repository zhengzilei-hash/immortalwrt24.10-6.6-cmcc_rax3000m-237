#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Modify default IP
sudo apt install libfuse-dev
rm -rf feeds/packages/lang/golang
git clone https://github.com/sbwml/packages_lang_golang -b 26.x feeds/packages/lang/golang

# 首启设置：默认主题 argon（其他主题保留）；关闭 ksmbd 避免与 samba4 抢 445
mkdir -p package/base-files/files/etc/uci-defaults
cat > package/base-files/files/etc/uci-defaults/97-ksmbd-off <<'EOS'
#!/bin/sh
[ -x /etc/init.d/ksmbd ] && /etc/init.d/ksmbd disable 2>/dev/null
uci -q set ksmbd.globals.enabled='0' 2>/dev/null
uci -q commit ksmbd 2>/dev/null
exit 0
EOS
cat > package/base-files/files/etc/uci-defaults/98-luci-theme <<'EOS'
#!/bin/sh
uci -q set luci.main.mediaurlbase='/luci-static/argon'
uci -q commit luci
exit 0
EOS
chmod +x package/base-files/files/etc/uci-defaults/97-ksmbd-off package/base-files/files/etc/uci-defaults/98-luci-theme
