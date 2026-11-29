# Our NAS feed: HEVC decoder for HEIC photo thumbnails (libheif → libvips → imagor). Decoder library only.
include $(TOPDIR)/rules.mk

PKG_NAME:=libde265
PKG_VERSION:=1.1.3
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/strukturag/libde265/releases/download/v$(PKG_VERSION)
PKG_HASH:=554228bd17788c99a7e63b37ab5634722190e6e2bf60c1dcb01cef328e133905

PKG_LICENSE:=LGPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
CMAKE_INSTALL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libde265
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=HEVC/H.265 video decoder library
  URL:=https://github.com/strukturag/libde265
  DEPENDS:=+libstdcpp
endef

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=ON \
	-DENABLE_SDL=OFF \
	-DENABLE_DECODER=OFF \
	-DENABLE_ENCODER=OFF \
	-DENABLE_SHERLOCK265=OFF \
	-DENABLE_INTERNAL_DEVELOPMENT_TOOLS=OFF \
	-DWITH_FUZZERS=OFF

define Package/libde265/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libde265.so* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libde265))
