# Source Archive Audit

## Recoverable components
- Main UI initialization and UI library references were readable at a structural level.
- A local FPS/performance utility was present.
- Translation and utility folders were present.

## Unavailable components
- The main loader and several utility modules were obfuscated/protected.
- BlockSpin files were short remote-loader stubs, not feature source.
- External Luarmor payloads were not included in the archive.
- Empty translation JSON files cannot provide translations.

## Rebuild decision
The repository keeps a clean mobile-first Studio interface and a reversible local visual-performance control. Protected payloads and executor-only gameplay automation are not reproduced.
