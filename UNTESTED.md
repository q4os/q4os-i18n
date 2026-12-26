# Untested changes (2026-10-05, 3.17.6-a1)

The package no longer ships q4os-base.mo, its last catalog: q4os-base 4.31.15-a1 installs it. The package builds empty (transitional). The q4os-base sources are synced from q4os-base 4.31.15-a1 (regenerated template, 18 complete languages, Czech and Hebrew new and machine written; template merged into the other 156 languages). New catalog wificonnect, mirrored from q4os-wificonnect 1.1-a9 (template, 18 languages, 156 skeletons); not shipped from here. Checked: every touched .po passes msgfmt -c, the built deb holds no file outside /usr/share/doc, a simulated upgrade resolves. Not checked: a real upgrade in a VM with a translated session. Delete this section then.

The calamares-debian sources of 18 languages are synced from q4os_live_calamares (six new languages, eight reviewed and no longer fuzzy); see the UNTESTED.md there. Not shipped from here.

q4os-shortcuts: new tool `a_q4os/apply_shortcuts.sh` (the directory is git-ignored, the tool lives in the working tree only). Run on scratch copies of 75 Q4OS desktop files: 54 gain lines, a second run changes nothing, existing lines are kept. Applied for real to q4os-base 4.31.15-a1 only. Not checked in a session: a translated Trinity menu showing the new names.

# Untested changes (2026-10-11)

Edited pt_BR catalogs: appsetup2, calamares-debian, cpuqinfo, desktop-profiler, q4os-base, q4os-shortcuts, q4os_lookswitcher, q4os_screenscaler, software-centre, um_config, update-manager, and welcome-screen. All 13 catalogs pass `msgfmt -c --check-format`. Runtime behavior in Q4OS desktop sessions was not tested. The lookswitcher placeholder header fields were removed without adding authorship or revision metadata. These catalog copies require synchronization by their owning packages.

- 2026-12-05 (a157): `q4os-kicker` catalog mirrored for volunteers (18 languages + `.pot_empty/q4os-kicker.pot`;
  owner copy `q4os_tde_patches/tdebase/q4os_kicker_po`, byte-identical) and `buildfs.sh` drops `q4os-kicker.mo`.
  q4os-i18n was not rebuilt: at its next build, check that no `q4os-kicker.mo` lands in the package.

- 2026-12-22 (a215): the 19 shipped languages are complete in all 16 catalogs. Written by Claude and not native-reviewed: cs and he update-manager, um_config, screenscaler, lookswitcher, shortcuts; es_AR winsetup; shortcuts of fr id ja tr uk zh_CN and the gaps of the others; the newest sv welcome-screen and calamares-debian strings. welcome-screen, calamares-debian (template too) and q4os-kicker synced from their packages; the untranslated skeleton languages were not merged with the two new templates.

- 2026-12-23 (a220): translations corrected in 19 languages after a two-reviewer read by Claude; only agreed, clear errors, not reviewed by native speakers; the same corrections are in every owning package (copies identical, drift check clean).
  Checked: msgfmt -c, msgids unchanged, placeholders, tags, accelerators, line breaks. Not checked: on screen (no build, no VM).
  Before / after / reason per string: task record a220 (REPORT.html).

- 2026-12-23 (a224): welcome-screen (autologin on, "Turn off") and appsetup2 (missing packages, administrator account): new strings synced from their packages, 19 languages. Written by Claude, not native-reviewed. Checked: msgfmt -c; copies identical. Not checked: on screen.

- 2026-12-26 (a229, TODO 284): desktop-profiler - two new strings (memory and free disk space named with their figures), the old "low in hardware resources" string removed; synced from q4os-sw-profiler 4.17.2-a2, 19 languages. Written by Claude, not native-reviewed. Seen on screen: English and Czech.
