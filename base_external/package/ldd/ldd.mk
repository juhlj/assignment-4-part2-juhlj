###############################################################
#
# LDD
#
###############################################################
LDD_VERSION = 'eb5e6ee7d3163668dfab1e5b9284e37bcff95ae1'

LDD_SITE = 'git@github.com:juhlj/aeld-assignment-7-ldd3-juhlj'
LDD_SITE_METHOD = git
LDD_LICENSE = GPL-2.0
LDD_MODULE_SUBDIRS += misc-modules/
LDD_MODULE_MAKE_OPTS = KVERSION=$(LINUX_VERSION_PROBED)
LDD_MODULE_SUBDIRS += scull/
define LDD_BUILD_CMDS
	$(MAKE) $(TARGET_CONFIGURE_OPTS) $(@D)/misc-modules/
	$(MAKE) $(TARGET_CONFIGURE_OPTS) $(@D)/scull/

endef
$(eval $(kernel-module))


define LDD_INSTALL_TARGET_CMDS
	$(INSTALL) -m 0755 $(@D)/init $(TARGET_DIR)/etc/init.d/S981ddmodules
	$(INSTALL) -m 0755 $(@D)/scull/scull_load $(TARGET_DIR)/bin/scull_load
	$(INSTALL) -m 0755 $(@D)/scull/scull_unload $(TARGET_DIR)/bin/scull_unload
	$(INSTALL) -m 0755 $(@D)/misc-modules/module_load $(TARGET_DIR)/bin/module_load
	$(INSTALL) -m 0755 $(@D)/misc-modules/module_unload $(TARGET_DIR)/bin/module_unload
endef
$(eval $(generic-package))
