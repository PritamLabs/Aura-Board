# Security and privacy

A keyboard handles sensitive input. Test with dummy text and keep another trusted keyboard available. Stop using the affected build if it behaves unexpectedly.

Report suspected vulnerabilities privately through GitHub private reporting if available, or request a private contact from PritamLabs without disclosing exploit details. Never post tokens, verification codes, keystrokes, clipboard contents, personal dictionaries or full device backups. Redact package lists and account names in logs.

Aura lighting uses key view state and timing. The build checks the lighting extension for direct calls to several text, clipboard and networking APIs. This limited check does not cover all indirect calls, the host keyboard, or every upstream patch. Features such as model downloads and emoji previews can use the network.

The Aura catalog excludes Developer options, FTP Server, Web Clipboard and Add Gboard Signature Bypass. Preserve the stock Android navigation and icon references. The build checks downloaded dependencies against a reviewed lock file. SHA-256 checks identify matching files and cannot establish publisher identity by themselves.
