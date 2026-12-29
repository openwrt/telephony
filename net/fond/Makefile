#
# Copyright (C) 2026 Matthias P. Walther <matthiaspeterw@aol.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=fond
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/MPW1412/fond/releases/download/v$(PKG_VERSION)
PKG_HASH:=0e258a884ef09889dc6df88dd5f15de55f618bb15c81789cf72741e8bc88d039

PKG_MAINTAINER:=Matthias P. Walther <matthiaspeterw@aol.com>
PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING

include $(INCLUDE_DIR)/package.mk

define Package/fond
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Telephony
  TITLE:=SIP line daemon for the FRITZ!Box 7360 SL phone port
  URL:=https://github.com/MPW1412/fond
  DEPENDS:=@TARGET_lantiq_xrx200 +kmod-avm-fon
endef

define Package/fond/description
  Registers the analogue phone port of the FRITZ!Box Fon WLAN 7360 SL as
  a SIP extension (RFC 3261, Digest authentication, RTP with G.711 A-law,
  RFC 4733 DTMF). It provides dial and ringback tones, detects DTMF and
  pulse dialling and uses the avm_fon kernel driver for the line.
  Configure it in /etc/config/fond.
endef

define Package/fond/conffiles
/etc/config/fond
endef

define Build/Compile
	$(MAKE) -C $(PKG_BUILD_DIR) build/fond-host \
		CC="$(TARGET_CC)" \
		CFLAGS="$(TARGET_CFLAGS) $(TARGET_LDFLAGS)" \
		VERSION="$(PKG_VERSION)"
endef

define Package/fond/install
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/build/fond-host $(1)/usr/sbin/fond
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/fond.init $(1)/etc/init.d/fond
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/fond.config $(1)/etc/config/fond
endef

$(eval $(call BuildPackage,fond))
