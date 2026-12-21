################################################################################
#
# radioberry
#
################################################################################

RADIOBERRY_VERSION = 39f6351f167e7dc3925debac8bf07ec9392cf4df
RADIOBERRY_SITE = $(call github,pa3gsb,Radioberry-2.x,$(RADIOBERRY_VERSION))
RADIOBERRY_LICENSE = Unlicense (driver source), GPL (module declaration)
RADIOBERRY_DEPENDENCIES = host-dtc rpi-firmware
RADIOBERRY_INSTALL_IMAGES = YES

ifeq ($(call qstrip,$(BR2_LINUX_KERNEL_DEFCONFIG)),bcm2712)
RADIOBERRY_MODULE_SUBDIRS = SBC/rpi-5/device_driver/pio-mode/driver
RADIOBERRY_LICENSE_FILES = $(RADIOBERRY_MODULE_SUBDIRS)/rb2-rp1-pio.c
RADIOBERRY_GATEWARE = SBC/rpi-5/releases/dev/CL025/radioberry.rbf
RADIOBERRY_CHECKSUM = cl025.sha256

define RADIOBERRY_INSTALL_PI5_MODPROBE
	$(INSTALL) -D -m 0644 $(RADIOBERRY_PKGDIR)/pi5-modprobe.conf \
		$(TARGET_DIR)/etc/modprobe.d/radioberry.conf
endef
RADIOBERRY_POST_INSTALL_TARGET_HOOKS += RADIOBERRY_INSTALL_PI5_MODPROBE
else
RADIOBERRY_MODULE_SUBDIRS = SBC/rpi-4/device_driver/driver
RADIOBERRY_LICENSE_FILES = $(RADIOBERRY_MODULE_SUBDIRS)/radioberry.c
RADIOBERRY_GATEWARE = SBC/rpi-4/releases/dev/CL016/radioberry.rbf
RADIOBERRY_CHECKSUM = cl016.sha256
endif

define RADIOBERRY_BUILD_CMDS
	$(HOST_DIR)/bin/dtc -@ -I dts -O dtb -o $(@D)/radioberry.dtbo \
		$(@D)/$(RADIOBERRY_MODULE_SUBDIRS)/radioberry.dts
endef

define RADIOBERRY_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0644 $(@D)/$(RADIOBERRY_GATEWARE) \
		$(TARGET_DIR)/lib/firmware/radioberry.rbf
	cd $(TARGET_DIR) && sha256sum -c $(RADIOBERRY_PKGDIR)/$(RADIOBERRY_CHECKSUM)
endef

define RADIOBERRY_INSTALL_IMAGES_CMDS
	$(INSTALL) -D -m 0644 $(@D)/radioberry.dtbo \
		$(BINARIES_DIR)/rpi-firmware/overlays/radioberry.dtbo
	grep -Fxq 'dtoverlay=radioberry' $(BINARIES_DIR)/rpi-firmware/config.txt || \
		echo 'dtoverlay=radioberry' >> $(BINARIES_DIR)/rpi-firmware/config.txt
endef

$(eval $(kernel-module))
$(eval $(generic-package))
