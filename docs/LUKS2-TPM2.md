# LUKS2-TPM2

## list LUKS2 keyslot

```bash
sudo systemd-cryptenroll /dev/<DEV_NAME>
```

## wipe tpm2 keyslot

```bash
sudo systemd-cryptenroll --wipe-slot=<SLOT_NUM> /dev/<DEV_NAME>
```

## enroll new keyslot

```bash
sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 --tpm2-with-pin=yes /dev/<DEV_NAME>
```
