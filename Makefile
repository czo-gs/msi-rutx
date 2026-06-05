# Filename: Makefile
# Author: Olivier Sirol <czo@free.fr>
# License: GPL-2.0 (http://www.gnu.org/copyleft)
# File Created: 17 September 2025
# Last Modified: Friday 05 June 2026, 13:29
# Edit Time: 6:03:13
# Description:
#
#       OpenWRT Makefile for msi
#
# Copyright: (C) 2025, 2026 Olivier Sirol <czo@free.fr>

include $(TOPDIR)/rules.mk

PKG_NAME:=msi-rutos
PKG_VERSION:=4.2.4
# Add _sdk-X.XX.X to PKG_RELEASE only if it's detected in the pwd path
PKG_RELEASE:=1$(shell pwd | grep -oP -- '-sdk-[0-9]+\.[0-9]+\.[0-9]+' | sed 's/-sdk-/_sdk-/')

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL_MSI:=https://github.com/EarthScope/msi.git
PKG_SOURCE_VERSION_MSI:=03d0c73fe3e9beedee6a781110f4d34ee6ae8561
PKG_SOURCE_SUBDIR:=$(PKG_NAME)-$(PKG_VERSION)
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Olivier SIROL <czo@ipgp.fr>

include $(INCLUDE_DIR)/package.mk

define Package/msi-rutos
	SECTION:=utils
	CATEGORY:=Utilities
	TITLE:=msi - miniSEED Inspector
	URL:=https://www.earthscope.org/
	DEPENDS:=+libcurl
endef

define Build/Prepare
	echo "#############################################  $(PKG_BUILD_DIR)"
	mkdir -p $(PKG_BUILD_DIR)
	cd $(PKG_BUILD_DIR) && git clone $(PKG_SOURCE_URL_MSI) && cd msi && git checkout $(PKG_SOURCE_VERSION_MSI)
endef

TARGET_CFLAGS += -I$(STAGING_DIR)/usr/include
# TARGET_LDFLAGS += -L$(STAGING_DIR)/usr/lib -lcurl

define Build/Compile
	@echo "#############################################  TARGET_CC: $(TARGET_CC)"
	@echo "#############################################  TARGET_CFLAGS: $(TARGET_CFLAGS)"
	@echo "#############################################  TARGET_LDFLAGS: $(TARGET_LDFLAGS)"
	$(MAKE) -C $(PKG_BUILD_DIR)/msi CC="$(TARGET_CC)" CFLAGS="$(TARGET_CFLAGS)" LDFLAGS="$(TARGET_LDFLAGS)"
endef

define Package/msi-rutos/description
	A general purpose tool for parsing miniSEED records.
endef

define Package/msi-rutos/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/msi/msi $(1)/usr/bin/
endef

$(eval $(call BuildPackage,msi-rutos))
