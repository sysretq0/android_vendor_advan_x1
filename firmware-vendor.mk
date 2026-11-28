# Staged hardware firmware blobs for Advan X1 (MT6789) mainline Android.
# Current stage: Stage 1-2 (no external firmware required; core clocks, pinctrl,
# watchdog, and UART0 run firmware-free).
#
# Stage 6 subsystems will add only the minimal hardware firmware they need:
#   - Stage 6c (Audio):   fs1599.fsm
#   - Stage 6d (Sensors): remoteproc_scp
#   - Stage 6e (Wi-Fi/BT): ConnSys soc2_2_ram_* + BT_FW.cfg / WMT_SOC.cfg / wifi.cfg
#   - Stage 6f (NFC):     st21nfc_fw7.bin

PRODUCT_COPY_FILES +=
