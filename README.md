# Tone AI

A native macOS SwiftUI assistant for creating guitar presets for the NUX Mighty 8BT MKII.

## Open in Xcode
Open `ToneAI.xcodeproj`, select the ToneAI scheme, and run on My Mac.

## Current status
- Native macOS SwiftUI interface with a dark graphite theme.
- Prompt composer and preset preview UI.
- Preset model and validation scaffold.
- AI inference and USB device communication are intentionally isolated behind service protocols and are not yet implemented.
- No cloud API keys or external services are required by the current scaffold.

## Planned
1. Verify the Mighty 8BT MKII preset format and supported parameter ranges.
2. Integrate a small redistributable local model (including its license and model files).
3. Investigate the device's USB protocol before implementing Apply.
