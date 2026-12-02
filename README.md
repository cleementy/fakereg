# FakeReg

KUAL extension that fakes a registration on a jailbroken Kindle Keyboard (K3, firmware 3.4.x)
by writing `/var/local/java/prefs/reginfo`, which unlocks Collections and related settings
without an Amazon account.

## Install
1. Copy this folder to `/mnt/us/extensions/fakereg/` on the Kindle.
2. Copy `fakereg.conf.example` to `fakereg.conf` and edit your values (it is gitignored).
3. In KUAL: FakeReg -> Register (fake). The screen goes white while the UI restarts.

## Notes
- Keep Wi-Fi off. Connecting can reset the registration.
- Undo with FakeReg -> Unregister (undo).
- Tested on one device only. Use at your own risk.

Claude Sonnet 5.5 was used to make this project work. Thanks AI :)
