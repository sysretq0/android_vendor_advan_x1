# Vendor firmware tree for Advan X1 (`vendor/advan/x1_mainline`)

**TL;DR:** Minimal staged hardware-firmware repo for `device/advan/x1_mainline`.
Intentionally empty during Stages 1–5; blobs are staged one subsystem at a time
in Stage 6 via `device/advan/x1_mainline/scripts/extract-firmware.sh`.

## Firmware schedule

| Stage | Subsystem | Blobs |
|-------|-----------|-------|
| 1–5 | Core boot, UFS, USB, Display, GPU | None |
| 6c | Audio (FS1599 amp) | `fs1599.fsm` |
| 6d | Sensors (SCP RV55) | `remoteproc_scp` |
| 6e | Wi-Fi / BT (MT6789 ConnSys) | **Not staged** — blobs kept in `proprietary/vendor/firmware/` but no driver loads them; re-stage when the ConnSys driver lands |
| 6f | NFC (ST21NFCD) | `st21nfc_fw7.bin` |

Zero proprietary MediaTek Android HALs or vendor `.so`/`.ko` binaries belong here.
