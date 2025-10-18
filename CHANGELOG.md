# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial Swift Package Manager support for espeak-ng
- Core `EspeakNG` class for speech synthesis
- `Voice` struct with predefined common voices (English US/GB, Spanish, French, German)
- `SynthesisOptions` struct for customizing speech parameters (rate, pitch, volume)
- Preset synthesis options (slow, fast, quiet, loud, highPitch, lowPitch)
- `EspeakNGError` enum for error handling
- System library integration via `CEspeakNG` module
- Comprehensive test suite
- Documentation and usage examples
- Dependency on espeak Swift package

### Features
- Text-to-speech synthesis
- Multiple voice support
- Voice listing and discovery
- Customizable speech rate, pitch, and volume
- Speech control (start, stop, check status)
- Cross-platform support (macOS, iOS, tvOS, watchOS)

## [1.0.0] - TBD

Initial release.
