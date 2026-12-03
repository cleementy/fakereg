# FakeReg

One-tap [KUAL](https://www.mobileread.com/forums/showthread.php?t=203326) extension that makes a jailbroken **Kindle Keyboard (Kindle 3)** think it's registered, with no Amazon account or internet needed.

Unregistered Kindles hide features like Collections. Since Amazon ended support for pre-2013 Kindles on May 20, 2026, these devices can't be registered the normal way, even after a factory reset. FakeReg writes a local registration file instead.

It does **not** connect to Amazon. The Kindle Store, cloud library and syncing stay unavailable.

## Tested on

| Device | Firmware | Status |
|---|---|---|
| Kindle Keyboard 3G (serial prefix **B006**) | 3.4.3 | Works (one tester) |

The Wi-Fi-only **B008** and UK 3G **B00A** run the same software family and may work, but they're untested. Other Kindle models use a different registration format and aren't supported.

## Requirements

A **jailbroken** Kindle Keyboard with **KUAL** installed.

## Install

1. Connect the Kindle by USB so it shows up as a drive.
2. Copy this folder to `extensions/fakereg/` on the drive.
3. Copy `fakereg.conf.example` to `fakereg.conf` and edit it (optional, see below).
4. Eject and open KUAL.

Files must use **LF line endings**. CRLF breaks the scripts. The included `.gitattributes` handles this if you clone with git.

## Configure

`fakereg.conf` holds your details and is gitignored. Without it, generic defaults are used.

```sh
DEVICE_NAME="My Kindle 3"      # device name
GIVEN_NAME="Kindle"            # first name
ACCOUNT_NAME="Kindle User"     # shown under Registration
EMAIL_PREFIX="kindleuser"      # without @kindle.com
```

Use plain Latin characters, and avoid double quotes, backticks and `$`.

## Use

1. In KUAL, tap **FakeReg > Register (fake)**.
2. The screen goes white for 30 to 45 seconds while the UI restarts.
3. Check **Menu > Settings** and look for Collections.

To change a value, edit `fakereg.conf` and register again. To undo, tap **Unregister (undo)**. A log is written to `fakereg_log.txt` on the drive root.

## Troubleshooting

| Problem | Fix |
|---|---|
| Not in KUAL | Close and reopen KUAL. Check that `config.xml` and `menu.json` are in `extensions/fakereg/`. |
| Nothing happens, no log | Check for CRLF line endings or a hidden `.txt` extension. |
| Still unregistered | Hard restart (hold power about 15 seconds) and check the log. |
| Registration disappears | Tap Register (fake) again. Old reports say Wi-Fi can reset it. |

## How it works

`fakereg.sh` writes a small XML file to `/var/local/java/prefs/reginfo` and runs `/etc/init.d/framework restart`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<response>
  <user_device_name>My Kindle 3</user_device_name>
  <given_name>Kindle</given_name>
  <name>Kindle User</name>
  <alias>kindleuser</alias>
</response>
```

Later Kindle models use a different format, which is why this only targets the Kindle Keyboard.

## Notes

- 2013 forum posts (older firmware) said Wi-Fi could reset a fake registration. On a B006 running 3.4.3, it stayed registered with Wi-Fi on.
- Use at your own risk.

## License

MIT. See [LICENSE](LICENSE).

## Credits

Written with help from Claude (Anthropic). The registration format came from MobileRead forum posts and from inspecting the Kindle's own framework code.
