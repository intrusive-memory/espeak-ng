import Foundation
import EspeakNG

// MARK: - Basic Examples

/// Example 1: Simple text-to-speech
func basicExample() throws {
    // Initialize
    try EspeakNG.shared.initialize()

    // Speak
    try EspeakNG.shared.speak("Hello, welcome to espeak-ng!")

    // Clean up
    EspeakNG.shared.terminate()
}

/// Example 2: Using different voices
func voiceExample() throws {
    try EspeakNG.shared.initialize()

    // Use English (US)
    try EspeakNG.shared.speak("This is American English", voice: .english_US)

    // Use English (GB)
    try EspeakNG.shared.speak("This is British English", voice: .english_GB)

    // Use French
    try EspeakNG.shared.speak("Bonjour, comment allez-vous?", voice: .french)

    EspeakNG.shared.terminate()
}

/// Example 3: Custom speech parameters
func customParametersExample() throws {
    try EspeakNG.shared.initialize()

    // Slow and low pitch
    let slowOptions = SynthesisOptions(rate: 100, pitch: 30, volume: 100)
    try EspeakNG.shared.speak("This is slow speech with low pitch", options: slowOptions)

    // Fast and high pitch
    let fastOptions = SynthesisOptions(rate: 250, pitch: 80, volume: 100)
    try EspeakNG.shared.speak("This is fast speech with high pitch", options: fastOptions)

    // Use preset options
    try EspeakNG.shared.speak("Quiet speech", options: .quiet)
    try EspeakNG.shared.speak("Loud speech", options: .loud)

    EspeakNG.shared.terminate()
}

/// Example 4: List available voices
func listVoicesExample() throws {
    try EspeakNG.shared.initialize()

    let voices = try EspeakNG.shared.getVoices()

    print("Available voices:")
    for voice in voices {
        let gender = voice.gender.map { g in
            switch g {
            case .male: return "Male"
            case .female: return "Female"
            case .notSpecified: return "N/A"
            }
        } ?? "N/A"

        print("  \(voice.name) (\(voice.identifier)) - \(voice.languages ?? "N/A") - \(gender)")
    }

    EspeakNG.shared.terminate()
}

/// Example 5: Find and use specific language voice
func findLanguageVoiceExample() throws {
    try EspeakNG.shared.initialize()

    let voices = try EspeakNG.shared.getVoices()

    // Find Spanish voice
    if let spanishVoice = voices.first(where: { $0.languages?.contains("es") == true }) {
        print("Using Spanish voice: \(spanishVoice.name)")
        try EspeakNG.shared.speak("Hola, ¿cómo estás?", voice: spanishVoice)
    }

    // Find German voice
    if let germanVoice = voices.first(where: { $0.languages?.contains("de") == true }) {
        print("Using German voice: \(germanVoice.name)")
        try EspeakNG.shared.speak("Guten Tag, wie geht es Ihnen?", voice: germanVoice)
    }

    EspeakNG.shared.terminate()
}

/// Example 6: Interrupt speech
func interruptExample() throws {
    try EspeakNG.shared.initialize()

    // Start speaking
    let longText = """
    This is a very long text that will take some time to speak. \
    We can interrupt it at any time by calling the stop method. \
    This is useful for implementing stop buttons in user interfaces.
    """

    try EspeakNG.shared.speak(longText)

    // Wait a bit then stop
    Thread.sleep(forTimeInterval: 1.0)
    EspeakNG.shared.stop()

    print("Speech stopped")

    EspeakNG.shared.terminate()
}

/// Example 7: Check if speaking
func checkSpeakingExample() throws {
    try EspeakNG.shared.initialize()

    try EspeakNG.shared.speak("This is a test message")

    while EspeakNG.shared.isSpeaking() {
        print("Still speaking...")
        Thread.sleep(forTimeInterval: 0.1)
    }

    print("Finished speaking")

    EspeakNG.shared.terminate()
}

/// Example 8: Error handling
func errorHandlingExample() {
    do {
        try EspeakNG.shared.initialize()
        try EspeakNG.shared.speak("Hello!")
        EspeakNG.shared.terminate()
    } catch EspeakNGError.initializationFailed(let code) {
        print("Failed to initialize espeak-ng: \(code)")
    } catch EspeakNGError.voiceNotFound(let name) {
        print("Voice not found: \(name)")
    } catch EspeakNGError.synthesisFailed(let code) {
        print("Synthesis failed: \(code)")
    } catch {
        print("Unknown error: \(error)")
    }
}

// MARK: - Advanced Examples

/// Example 9: Reading a document aloud
func readDocumentExample(filePath: String) throws {
    try EspeakNG.shared.initialize()

    // Read file
    let content = try String(contentsOfFile: filePath, encoding: .utf8)

    // Split into sentences for better control
    let sentences = content.components(separatedBy: ". ")

    for (index, sentence) in sentences.enumerated() {
        guard !sentence.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { continue }

        print("Reading sentence \(index + 1)/\(sentences.count)")
        try EspeakNG.shared.speak(sentence)

        // Check if stopped
        if !EspeakNG.shared.isSpeaking() {
            break
        }
    }

    EspeakNG.shared.terminate()
}

/// Example 10: Multi-language support
func multiLanguageExample() throws {
    try EspeakNG.shared.initialize()

    let greetings = [
        ("English", Voice.english_US, "Hello, how are you?"),
        ("Spanish", Voice.spanish, "Hola, ¿cómo estás?"),
        ("French", Voice.french, "Bonjour, comment allez-vous?"),
        ("German", Voice.german, "Guten Tag, wie geht es Ihnen?")
    ]

    for (language, voice, text) in greetings {
        print("Speaking in \(language)...")
        try EspeakNG.shared.speak(text, voice: voice)
        Thread.sleep(forTimeInterval: 0.5) // Brief pause between languages
    }

    EspeakNG.shared.terminate()
}

// MARK: - Main

// Uncomment to run examples:
// try? basicExample()
// try? voiceExample()
// try? customParametersExample()
// try? listVoicesExample()
// try? findLanguageVoiceExample()
// try? interruptExample()
// try? checkSpeakingExample()
// errorHandlingExample()
// try? multiLanguageExample()
