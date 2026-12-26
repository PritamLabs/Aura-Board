# Release checklist

Automated checks cover package integrity, patch names, theme archives, selected privacy-sensitive API references and stock icon preservation on a sample manifest. Device checks below are pending.

Target Gboard 18.8.3.1022711984-release-arm64-v8a on Realme RMX3392, Android 14. Record Morphe Manager and patcher versions with each result.

- [ ] Patch original Gboard with only Aura Board selected. Confirm the RGB patch runs without an InstructionExtensions error.
- [ ] Check the launcher and IME picker show Aura Board with stock artwork. Confirm the original keyboard remains available.
- [ ] Open Patches, return from search and rotate. Check one RGB control appears each time.
- [ ] Tap each of the five themes. Compare preview to actual keys and reopen after a process restart.
- [ ] Type quickly, pause and resume. Inspect the spacebar sweep, press highlight and idle breathing. Confirm no app content shows through the matte background.
- [ ] Test haptics on letters, space, enter and backspace. Turn off system touch vibration and check that the system preference is respected.
- [ ] Open emoji search, emoji, GIF and sticker panels. Check for leaked lighting and verify system emoji rendering.
- [ ] Toggle Android battery saver and confirm lighting dims and restores. Simulate low battery on an emulator for the 20% and 10% thresholds.
- [ ] Check standard keyboard switching, portrait and landscape, one-handed mode and repeated hide/show cycles.
- [ ] Switch back to the backup keyboard and verify rollback before distributing a build.
