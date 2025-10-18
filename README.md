# EspeakNG

A Swift package wrapper for the espeak-ng text-to-speech engine.

## Overview

EspeakNG is a Swift package that provides a modern, idiomatic Swift interface to the espeak-ng text-to-speech synthesis library. It includes:

- Clean Swift API for speech synthesis
- Support for multiple voices and languages
- Customizable speech parameters (rate, pitch, volume)
- Error handling with Swift's native error system
- Type-safe voice and option configurations

## Requirements

- Swift 5.9+
- macOS 10.15+, iOS 13+, tvOS 13+, or watchOS 6+
- espeak-ng library installed on the system

## Installation

### Installing espeak-ng

Before using this package, you need to install the espeak-ng library:

**macOS (Homebrew):**
```bash
brew install espeak-ng
```

**Ubuntu/Debian:**
```bash
sudo apt-get install libespeak-ng-dev
```

### Adding the Package

Add EspeakNG to your Swift package dependencies in `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/intrusive-memory/espeak-ng", from: "1.0.0")
]
```

Then add it to your target dependencies:

```swift
.target(
    name: "YourTarget",
    dependencies: ["EspeakNG"]
)
```

## Usage

### Basic Speech Synthesis

```swift
import EspeakNG

// Initialize espeak-ng
try EspeakNG.shared.initialize()

// Speak some text
try EspeakNG.shared.speak("Hello, world!")

// Clean up when done
EspeakNG.shared.terminate()
```

### Using Different Voices

```swift
// Use a predefined voice
try EspeakNG.shared.speak("Hello!", voice: .english_GB)

// Or get available voices and choose one
let voices = try EspeakNG.shared.getVoices()
if let spanishVoice = voices.first(where: { $0.languages?.contains("es") == true }) {
    try EspeakNG.shared.speak("Hola!", voice: spanishVoice)
}
```

### Customizing Speech Parameters

```swift
// Create custom options
let options = SynthesisOptions(
    rate: 150,    // Words per minute (default: 175)
    pitch: 60,    // Pitch (0-99, default: 50)
    volume: 120   // Volume (0-200, default: 100)
)

try EspeakNG.shared.speak("Custom speech parameters", options: options)

// Or use preset options
try EspeakNG.shared.speak("Fast speech", options: .fast)
try EspeakNG.shared.speak("Slow speech", options: .slow)
try EspeakNG.shared.speak("Quiet speech", options: .quiet)
```

### Advanced Usage

```swift
// Set a voice for multiple utterances
try EspeakNG.shared.setVoice(.french)
try EspeakNG.shared.speak("Bonjour")
try EspeakNG.shared.speak("Comment allez-vous?")

// Check if currently speaking
if EspeakNG.shared.isSpeaking() {
    print("Speaking...")
}

// Stop current speech
EspeakNG.shared.stop()

// List all available voices
let allVoices = try EspeakNG.shared.getVoices()
for voice in allVoices {
    print("\(voice.name) (\(voice.identifier))")
}
```

## API Reference

### EspeakNG

Main class for speech synthesis.

#### Methods

- `initialize(outputType:bufferLength:dataPath:)` - Initialize espeak-ng
- `speak(_:voice:options:)` - Synthesize text to speech
- `setVoice(_:)` - Set the current voice
- `getVoices()` - Get list of available voices
- `stop()` - Stop current speech
- `isSpeaking()` - Check if currently speaking
- `terminate()` - Terminate espeak-ng

### Voice

Represents a voice with properties:
- `identifier` - Unique voice identifier
- `name` - Human-readable name
- `languages` - Supported language codes
- `gender` - Voice gender (male/female/not specified)
- `age` - Voice age

Predefined voices:
- `.english_US`
- `.english_GB`
- `.spanish`
- `.french`
- `.german`

### SynthesisOptions

Configuration for speech synthesis:
- `rate` - Speech rate (80-450 WPM, default: 175)
- `pitch` - Pitch adjustment (0-99, default: 50)
- `volume` - Volume (0-200, default: 100)
- `wordGap` - Pause between words
- `capitals` - Capital letter emphasis

Preset options:
- `.default`
- `.slow`
- `.fast`
- `.quiet`
- `.loud`
- `.highPitch`
- `.lowPitch`

### EspeakNGError

Errors that can occur:
- `.initializationFailed(code:)` - Initialization failed
- `.notInitialized` - espeak-ng not initialized
- `.synthesisFailed(code:)` - Synthesis failed
- `.voiceNotFound(name:)` - Voice not found
- `.notImplemented(feature:)` - Feature not implemented
- `.invalidParameter(_:)` - Invalid parameter
- `.internalError(_:)` - Internal error

## Example App

```swift
import SwiftUI
import EspeakNG

@main
struct MyApp: App {
    init() {
        // Initialize espeak-ng when app launches
        try? EspeakNG.shared.initialize()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var text = "Hello, world!"
    @State private var selectedVoice: Voice = .english_US
    @State private var rate: Double = 175

    var body: some View {
        VStack(spacing: 20) {
            TextField("Text to speak", text: $text)
                .textFieldStyle(.roundedBorder)
                .padding()

            HStack {
                Text("Rate: \(Int(rate))")
                Slider(value: $rate, in: 80...450)
            }
            .padding()

            Button("Speak") {
                let options = SynthesisOptions(rate: Int32(rate))
                try? EspeakNG.shared.speak(text, voice: selectedVoice, options: options)
            }
            .buttonStyle(.borderedProminent)

            Button("Stop") {
                EspeakNG.shared.stop()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}
```

## Dependencies

This package depends on:
- [espeak](https://github.com/intrusive-memory/espeak) - Swift wrapper for the base espeak library

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This package is a wrapper for espeak-ng, which is licensed under GPL v3. Please ensure your use complies with espeak-ng's licensing terms.

## Acknowledgments

- espeak-ng project: https://github.com/espeak-ng/espeak-ng
- espeak Swift package: https://github.com/intrusive-memory/espeak

## Support

For issues and feature requests, please use the GitHub issue tracker.
