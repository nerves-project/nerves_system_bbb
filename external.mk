# Include system-specific packages
include $(sort $(wildcard $(NERVES_DEFCONFIG_DIR)/package/*/*.mk))

# The kernel builds in the AM335x power management firmware
# (CONFIG_EXTRA_FIRMWARE). The TI kernel patches used to provide it in the
# kernel's firmware directory, but upstream Linux doesn't have one, so copy it
# from the am33x-cm3 package.
NERVES_BBB_KERNEL_FIRMWARE = am335x-pm-firmware.elf am335x-bone-scale-data.bin \
	am335x-evm-scale-data.bin am43x-evm-scale-data.bin

define NERVES_BBB_COPY_KERNEL_FIRMWARE
	mkdir -p $(LINUX_DIR)/firmware
	cp $(addprefix $(AM33X_CM3_DIR)/bin/,$(NERVES_BBB_KERNEL_FIRMWARE)) $(LINUX_DIR)/firmware/
endef
LINUX_PRE_BUILD_HOOKS += NERVES_BBB_COPY_KERNEL_FIRMWARE

# This file is read after linux.mk, so adding am33x-cm3 to LINUX_DEPENDENCIES
# here would be too late. Order the kernel's configure step after it instead.
$(LINUX_TARGET_CONFIGURE): | am33x-cm3
