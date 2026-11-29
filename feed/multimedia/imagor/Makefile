# Our NAS feed: imagor, the libvips thumbnail server OpenCloud's webdav service sends thumbnail jobs to
# (WEBDAV_THUMBNAILS_GENERATOR_URL). Listens on 127.0.0.1 only; settings in /etc/config/imagor.
include $(TOPDIR)/rules.mk

PKG_NAME:=imagor
PKG_VERSION:=1.10.6
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/cshum/imagor/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=cd3ce58bf41d13016d1780f2d4526fb08ddb9650181a6c299f3d3a34a6c936f4

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=golang/host
PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=no-mips16

GO_PKG:=github.com/cshum/imagor
GO_PKG_BUILD_PKG:=$(GO_PKG)/cmd/imagor

include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/golang/golang-package.mk

# cgo finds libvips through OpenWrt's pkg-config wrapper (target staging dir)
GO_PKG_TARGET_VARS += \
	PKG_CONFIG="$(STAGING_DIR_HOST)/bin/pkg-config" \
	PKG_CONFIG_PATH="$(STAGING_DIR)/usr/lib/pkgconfig:$(STAGING_DIR)/usr/share/pkgconfig" \
	PKG_CONFIG_LIBDIR="$(STAGING_DIR)/usr/lib/pkgconfig:$(STAGING_DIR)/usr/share/pkgconfig"

define Package/imagor
  SECTION:=multimedia
  CATEGORY:=Multimedia
  TITLE:=Image processing server (libvips), thumbnail backend for OpenCloud
  URL:=https://github.com/cshum/imagor
  DEPENDS:=$(GO_ARCH_DEPENDS) +vips
  USERID:=imagor=498:imagor=498
endef

define Package/imagor/conffiles
/etc/config/imagor
endef

define Package/imagor/install
	$(call GoPackage/Package/Install/Bin,$(1))
	$(INSTALL_DIR) $(1)/etc/init.d $(1)/etc/config
	$(INSTALL_BIN) ./files/imagor.init $(1)/etc/init.d/imagor
	$(INSTALL_CONF) ./files/imagor.config $(1)/etc/config/imagor
endef

$(eval $(call GoBinPackage,imagor))
$(eval $(call BuildPackage,imagor))
