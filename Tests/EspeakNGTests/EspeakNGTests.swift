import XCTest
@testable import EspeakNG

final class EspeakNGTests: XCTestCase {

    override func setUp() {
        super.setUp()
        // Initialize espeak-ng before each test
        try? EspeakNG.shared.initialize()
    }

    override func tearDown() {
        super.tearDown()
        // Clean up after each test
        EspeakNG.shared.terminate()
    }

    func testInitialization() throws {
        // Test that espeak-ng can be initialized
        let espeak = EspeakNG()
        XCTAssertNoThrow(try espeak.initialize())
        espeak.terminate()
    }

    func testGetVoices() throws {
        // Test retrieving available voices
        let voices = try EspeakNG.shared.getVoices()
        XCTAssertFalse(voices.isEmpty, "Should have at least one voice available")

        // Check that voices have valid identifiers
        for voice in voices {
            XCTAssertFalse(voice.identifier.isEmpty, "Voice identifier should not be empty")
            XCTAssertFalse(voice.name.isEmpty, "Voice name should not be empty")
        }
    }

    func testSetVoice() throws {
        // Test setting a voice
        let voice = Voice.english_US
        XCTAssertNoThrow(try EspeakNG.shared.setVoice(voice))
    }

    func testBasicSpeech() throws {
        // Test basic speech synthesis
        // Note: This test may not produce audible output in test environment
        let text = "Hello, this is a test."
        XCTAssertNoThrow(try EspeakNG.shared.speak(text))
    }

    func testSpeechWithOptions() throws {
        // Test speech with custom options
        let text = "Testing with options."
        let options = SynthesisOptions(rate: 150, pitch: 60, volume: 80)
        XCTAssertNoThrow(try EspeakNG.shared.speak(text, options: options))
    }

    func testSpeechWithVoice() throws {
        // Test speech with specific voice
        let text = "Testing with specific voice."
        XCTAssertNoThrow(try EspeakNG.shared.speak(text, voice: .english_GB))
    }

    func testStopSpeech() throws {
        // Test stopping speech
        let text = "This is a longer text that will be stopped mid-speech."
        try EspeakNG.shared.speak(text)
        EspeakNG.shared.stop()
        XCTAssertFalse(EspeakNG.shared.isSpeaking(), "Speech should be stopped")
    }

    func testPresetOptions() {
        // Test that preset options are configured correctly
        XCTAssertEqual(SynthesisOptions.slow.rate, 120)
        XCTAssertEqual(SynthesisOptions.fast.rate, 250)
        XCTAssertEqual(SynthesisOptions.quiet.volume, 50)
        XCTAssertEqual(SynthesisOptions.loud.volume, 150)
        XCTAssertEqual(SynthesisOptions.highPitch.pitch, 80)
        XCTAssertEqual(SynthesisOptions.lowPitch.pitch, 20)
    }

    func testVoiceEquality() {
        // Test voice equality
        let voice1 = Voice.english_US
        let voice2 = Voice.english_US
        let voice3 = Voice.english_GB

        XCTAssertEqual(voice1, voice2)
        XCTAssertNotEqual(voice1, voice3)
    }

    func testErrorHandling() {
        // Test error when not initialized
        let espeak = EspeakNG()
        XCTAssertThrowsError(try espeak.speak("test")) { error in
            guard case EspeakNGError.notInitialized = error else {
                XCTFail("Expected notInitialized error")
                return
            }
        }
    }
}
