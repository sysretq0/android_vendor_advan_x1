# Staged hardware firmware blobs for Advan X1 (MT6789) mainline Android.
# Current stage: Stage 6e (Chipone ICNL9922C SPI TDDI touchscreen firmware +
# MediaTek MT6789 CONNSYS SOC2_2 Wi-Fi/BT firmware and configs).
#
# Notes:
#   - Stage 6c (Audio):    FS1599 amp uses pure I2C register programming (no fw)
#   - Stage 6d (Sensors):  SCP RV55 firmware is preloaded by LK/preloader
#   - Stage 6f (NFC):      st21nfc_fw7.bin (pending)

VENDOR_ADVAN_X1_PATH := vendor/advan/x1_mainline

PRODUCT_COPY_FILES += \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/chipone/icnl9922c.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/chipone/icnl9922c.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/WIFI_RAM_CODE_soc2_2_1d_1.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE_soc2_2_1d_1.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/WIFI_RAM_CODE_soc2_2_1e_1.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE_soc2_2_1e_1.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/WMT_SOC.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/WMT_SOC.cfg \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_bt_1d_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_bt_1d_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_bt_1e_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_bt_1e_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_mcu_1d_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_mcu_1d_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_mcu_1e_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_mcu_1e_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_wifi_1d_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_wifi_1d_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/soc2_2_ram_wifi_1e_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/soc2_2_ram_wifi_1e_1_hdr.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/wifi.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/wifi.cfg
