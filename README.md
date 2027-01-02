# Q4OS translations

Please find files for a specific language: "q4os-tools/[languagecode]/[anyfile].po" and translate related '.po' files using 'poedit' application.

This repository holds the translation sources only. Each catalog is compiled and shipped by the Q4OS package it belongs to, and accepted translations are copied there:

| Catalog | Shipped by |
|---|---|
| appsetup2 | q4os-setup |
| calamares-debian | calamares-settings (live media installer) |
| cpuqinfo | q4os-cpuq |
| desktop-profiler | q4os-sw-profiler |
| q4os-base | q4os-base |
| q4os-account | q4os-account |
| q4os-kicker | kicker-trinity (the start menu) |
| q4os_lookswitcher | lookswitcher-trinity |
| q4os_screenscaler | q4os-screenscaler |
| software-centre | q4os-swcentre |
| um_config, update-manager | q4os-updater |
| welcome-screen | q4os-welcome |
| wificonnect | q4os-wificonnect |
| winsetup | q4os-winsetup (the Windows installer) |
| q4os-shortcuts | written into the menu and desktop entries of the packages that own them |

## Rules for translators

- Translate only the `msgstr` lines. Never change a `msgid` or a `.pot` file: the original texts are changed in the package that owns them.
- Keep placeholders such as `%1` or `%s`, tags such as `<b>`, and the existing line formatting.
- Change only the catalogs and languages you really work on, please don't regenerate the others.
- Tool names are translated, with one name per tool and language: use exactly the name from the tool's window title and menu entry everywhere. Q4OS, Trinity, Plasma and package names stay as they are.
- Mark machine translated entries as `#, fuzzy` until a native speaker has read them.
- Check your file with `msgfmt -c --check-format <file>.po`.
- Forks made before 2024 have an older history. Please start from a fresh fork.

## Building

The package built from this repository is empty, it only replaces older versions that contained the translations. To build it, install the build dependencies listed in `debian/control` and run:

```
dpkg-buildpackage -b -uc -us
```

## License

GNU GPL version 2 or later, see [LICENSE](LICENSE). The translators are named in the files.
