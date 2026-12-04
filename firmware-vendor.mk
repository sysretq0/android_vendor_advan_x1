# Staged hardware firmware blobs for Advan X1 (MT6789) mainline Android.
# Current stage: Stage 6d (Chipone ICNL9922C SPI TDDI touchscreen firmware).
#
# Notes:
#   - Stage 6c (Audio):    FS1599 amp uses pure I2C register programming (no fw)
#   - Stage 6d (Sensors):  SCP RV55 firmware is preloaded by LK/preloader
#   - Stage 6e (ConnSys):  NOT staged. The CONNSYS SOC2_2 Wi-Fi/BT blobs
#     (WIFI_RAM_CODE_*, WMT_SOC.cfg, soc2_2_ram_*, wifi.cfg) are still in
#     proprietary/vendor/firmware/ but nothing loads them: there is no
#     Wi-Fi/BT driver in the Android kernel tree, so staging them only
#     shipped dead weight and implied a working radio. Re-stage them
#     when the ConnSys driver lands.
#   - Stage 6f (NFC):      st21nfc_fw7.bin (pending)

VENDOR_ADVAN_X1_PATH := vendor/advan/x1_mainline

PRODUCT_COPY_FILES += \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/chipone/icnl9922c.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/firmware/chipone/icnl9922c.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/chipone/icnl9922c.bin \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/lib/optee_armtz/4d573443-6a56-4272-ac6f-2425af9ef9bb.ta:$(TARGET_COPY_OUT_VENDOR)/lib/optee_armtz/4d573443-6a56-4272-ac6f-2425af9ef9bb.ta \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/lib/optee_armtz/4d573443-6a56-4272-ac6f-2425af9ef9bb.ta:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/optee_armtz/4d573443-6a56-4272-ac6f-2425af9ef9bb.ta \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/lib/optee_armtz/dba51a17-0563-11e7-93b1-6fa7b0071a51.ta:$(TARGET_COPY_OUT_VENDOR)/lib/optee_armtz/dba51a17-0563-11e7-93b1-6fa7b0071a51.ta \
    $(VENDOR_ADVAN_X1_PATH)/proprietary/vendor/lib/optee_armtz/dba51a17-0563-11e7-93b1-6fa7b0071a51.ta:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/optee_armtz/dba51a17-0563-11e7-93b1-6fa7b0071a51.ta
