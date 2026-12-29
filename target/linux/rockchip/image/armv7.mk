# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2024 RK3506 OpenWrt Port

define Device/rk3506
  $(Device/arm32)
  SOC := rk3506
  BOOT_SCRIPT:= rk3506
  KERNEL_LOADADDR := 0x03200000
  DEVICE_DTS_LOADADDR := 0x02000000
endef

define Device/rk3506-nand
  $(Device/arm32)
  $(Device/NAND)
  SOC := rk3506
  BOOT_SCRIPT := rk3506
  KERNEL_LOADADDR := 0x03200000
  DEVICE_DTS_LOADADDR := 0x02000000
endef

### Devices ###

define Device/hzhy_mini_evm_emmc
  $(Device/rk3506)
  DEVICE_VENDOR := HZHY
  DEVICE_MODEL := RK3506SP MiniEVM (eMMC)
  DEVICE_DTS := HZ-RK3506SP_MiniEVM_EMMC
  DEVICE_PACKAGES := kmod-usb-hid kmod-usb-ohci kmod-usb2 kmod-usb-storage \
    kmod-usb-storage-extras kmod-usb-net kmod-usb-core kmod-gpio-button-hotplug \
    urandom-seed
endef
TARGET_DEVICES += hzhy_mini_evm_emmc

define Device/hzhy_mini_evm_nand
  $(Device/rk3506)
  DEVICE_VENDOR := HZHY
  DEVICE_MODEL := RK3506SP MiniEVM (NAND)
  DEVICE_DTS := HZ-RK3506SP_MiniEVM_NAND
  DEVICE_PACKAGES := kmod-usb-hid kmod-usb-ohci kmod-usb2 kmod-usb-storage \
    kmod-usb-storage-extras kmod-usb-net kmod-usb-core kmod-gpio-button-hotplug \
    kmod-mtd-rw urandom-seed
endef
TARGET_DEVICES += hzhy_mini_evm_nand

define Device/hzhy_mini_evm_sd
  $(Device/rk3506)
  DEVICE_VENDOR := HZHY
  DEVICE_MODEL := RK3506SP MiniEVM (SD)
  DEVICE_DTS := HZ-RK3506SP_MiniEVM_SD
  DEVICE_PACKAGES := kmod-usb-hid kmod-usb-ohci kmod-usb2 kmod-usb-storage \
    kmod-usb-storage-extras kmod-usb-net kmod-usb-core kmod-gpio-button-hotplug \
    urandom-seed
  UBOOT_DEVICE_NAME := evb-rk3506
endef
TARGET_DEVICES += hzhy_mini_evm_sd

define Device/vanxoak_vx-hd-rk3506g-iot
  $(Device/rk3506)
  DEVICE_VENDOR := Vanxoak
  DEVICE_MODEL := HD-RK3506G-IOT (SD)
  # UBOOT_DEVICE_NAME := evb-rk3506
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-ds1307 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
    luci-app-freeioe luci-proto-qmi \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
	kmod-bluetooth rtl8723bu-bt-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += vanxoak_vx-hd-rk3506g-iot

define Device/vanxoak_vx-hd-rk3506g-iot-spinand
  $(Device/rk3506-nand)
  DEVICE_VENDOR := Vanxoak
  DEVICE_MODEL := HD-RK3506G-IOT (SPINAND)
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-ds1307 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
    luci-app-freeioe luci-proto-qmi \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
	kmod-bluetooth rtl8723bu-bt-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += vanxoak_vx-hd-rk3506g-iot-spinand

define Device/vanxoak_vx-hd-rk3506g-m-iot
  $(Device/rk3506)
  DEVICE_VENDOR := Vanxoak
  DEVICE_MODEL := HD-RK3506G-M-IOT (SD)
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-hym8563 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
	kmod-regulator-userspace-consumer \
	kmod-aic8800-usb aic8800-usb-firmware \
    luci-app-freeioe luci-proto-qmi \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += vanxoak_vx-hd-rk3506g-m-iot

define Device/vanxoak_vx-hd-rk3506g-m-iot-spinand
  $(Device/rk3506-nand)
  DEVICE_VENDOR := Vanxoak
  DEVICE_MODEL := HD-RK3506G-M-IOT (SPINAND)
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-hym8563 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
	kmod-regulator-userspace-consumer \
	kmod-aic8800-usb aic8800-usb-firmware \
    luci-app-freeioe luci-proto-qmi \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += vanxoak_vx-hd-rk3506g-m-iot-spinand

define Device/kooiot_tlink-dly-m304
  $(Device/rk3506)
  DEVICE_VENDOR := KooIoT
  DEVICE_MODEL := ThingsLink DLY-M304 (SD)
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-hym8563 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-ch341 kmod-usb-serial-ch343 \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
	kmod-usb-net-ch397 \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
	kmod-regulator-userspace-consumer \
	kmod-aic8800-usb aic8800-usb-firmware \
    luci-app-freeioe luci-app-tty-alias \
	luci-proto-qmi luci-proto-ncm \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += kooiot_tlink-dly-m304

define Device/kooiot_tlink-dly-m304-spinand
  $(Device/rk3506-nand)
  DEVICE_VENDOR := KooIoT
  DEVICE_MODEL := ThingsLink DLY-M304 (SPINAND)
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-hym8563 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-ch341 kmod-usb-serial-ch343 \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
	kmod-usb-net-ch397 \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
	kmod-regulator-userspace-consumer \
	kmod-aic8800-usb aic8800-usb-firmware \
    luci-app-freeioe luci-app-tty-alias \
	luci-proto-qmi luci-proto-ncm \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += kooiot_tlink-dly-m304-spinand

define Device/kooiot_tlink-dly-m202-spinand
  $(Device/rk3506-nand)
  DEVICE_VENDOR := KooIoT
  DEVICE_MODEL := ThingsLink DLY-M202 (SPINAND)
  UBOOT_DEVICE_NAME := tlink-dly-m304-spinand
  DEVICE_PACKAGES:=kmod-gpio-button-hotplug \
    kmod-leds-gpio kmod-ledtrig-heartbeat \
    kmod-ledtrig-netdev kmod-ledtrig-gpio \
    kmod-rtc-hym8563 kmod-usb-net-asix \
    kmod-usb-serial kmod-usb-serial-option \
    kmod-usb-serial-ch341 kmod-usb-serial-ch343 \
    kmod-usb-serial-qualcomm kmod-usb-net-qmi-wwan \
    kmod-usb-net-cdc-eem kmod-usb-net-cdc-ether \
    kmod-usb-net-cdc-mbim kmod-usb-net-rndis \
    kmod-usb-xhci-pci kmod-i2c-fusb30x \
    kmod-phy-motorcomm kmod-mmc kmod-can \
    kmod-can-rockchip-rk3576 kmod-can-raw ip-full \
    kmod-ata-ahci kmod-ata-ahci-dwc \
	kmod-regulator-userspace-consumer \
	kmod-aic8800-usb aic8800-usb-firmware \
    luci-app-freeioe luci-app-tty-alias \
	luci-proto-qmi luci-proto-ncm \
    luci-proto-3g luci-proto-wwan \
    tlink-r7-firmware wpad-basic-mbedtls \
	kmod-rtw88-8723du rtl8723bu-firmware \
    tinc-freeioe-tunnel iperf3 \
    uqmi fdisk usbutils freeioe wwan-watch \
    blockd kmod-eeprom-at24 fdisk
endef
TARGET_DEVICES += kooiot_tlink-dly-m202-spinand

