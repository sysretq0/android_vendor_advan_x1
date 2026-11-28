# Staged hardware firmware blobs for Advan X1 (MT6789) mainline Android.
# Current stage: Stage 6a/6b (Chipone ICNL9922C SPI TDDI touchscreen firmware
# staged for both Android /vendor/firmware and AOSP Recovery ramdisk).
#
# Upcoming Stage 6 subsystems will add only the minimal hardware firmware they need:
#   - Stage 6c (Audio):    fs1599.fsm
#   - Stage 6d (Sensors):  remoteproc_scp
#   - Stage 6e (Wi-Fi/BT): ConnSys soc2_2_ram_* + BT_FW.cfg / WMT_SOC.cfg / wifi.cfg
#   - Stage 6f (NFC):      st21nfc_fw7.bin

VENDOR_ADVAN_X1_PATH := vendor/advan/x1_mainline

PRODUCT_COPY_FILES += \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/chipone/icnl9922c.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/chipone/icnl9922c.bin
