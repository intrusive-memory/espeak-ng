import Foundation
import CEspeakNG

/// A Swift wrapper for the espeak-ng text-to-speech engine
public class EspeakNG {

    /// Shared singleton instance
    public static let shared = EspeakNG()

    private var isInitialized = false

    /// Initialize espeak-ng with the specified options
    /// - Parameters:
    ///   - outputType: The audio output type (default: .synchronous)
    ///   - bufferLength: Buffer length in milliseconds (default: 0)
    ///   - dataPath: Path to espeak-ng-data directory (default: nil uses system default)
    /// - Throws: EspeakNGError if initialization fails
    public func initialize(
        outputType: OutputType = .synchronous,
        bufferLength: Int32 = 0,
        dataPath: String? = nil
    ) throws {
        guard !isInitialized else { return }

        let result = espeak_Initialize(
            outputType.rawValue,
            bufferLength,
            dataPath,
            0
        )

        guard result >= 0 else {
            throw EspeakNGError.initializationFailed(code: result)
        }

        isInitialized = true
    }

    /// Synthesize text to speech
    /// - Parameters:
    ///   - text: The text to synthesize
    ///   - voice: Optional voice to use (default: nil uses current voice)
    ///   - options: Synthesis options
    /// - Throws: EspeakNGError if synthesis fails
    public func speak(
        _ text: String,
        voice: Voice? = nil,
        options: SynthesisOptions = SynthesisOptions()
    ) throws {
        try ensureInitialized()

        if let voice = voice {
            try setVoice(voice)
        }

        // Apply options
        if let rate = options.rate {
            espeak_SetParameter(espeakRATE, rate, 0)
        }

        if let pitch = options.pitch {
            espeak_SetParameter(espeakPITCH, pitch, 0)
        }

        if let volume = options.volume {
            espeak_SetParameter(espeakVOLUME, volume, 0)
        }

        let result = espeak_Synth(
            text,
            text.utf8.count,
            0,
            POS_CHARACTER,
            0,
            espeakCHARS_UTF8 | espeakENDPAUSE,
            nil,
            nil
        )

        guard result == EE_OK else {
            throw EspeakNGError.synthesisFailed(code: result)
        }

        // Wait for synthesis to complete
        espeak_Synchronize()
    }

    /// Set the current voice
    /// - Parameter voice: The voice to use
    /// - Throws: EspeakNGError if voice setting fails
    public func setVoice(_ voice: Voice) throws {
        try ensureInitialized()

        let result = espeak_SetVoiceByName(voice.identifier)
        guard result == EE_OK else {
            throw EspeakNGError.voiceNotFound(name: voice.identifier)
        }
    }

    /// Get a list of available voices
    /// - Returns: Array of available voices
    public func getVoices() throws -> [Voice] {
        try ensureInitialized()

        var voices: [Voice] = []
        var voiceList = espeak_ListVoices(nil)

        while let voicePtr = voiceList?.pointee {
            if let voice = Voice(from: voicePtr) {
                voices.append(voice)
            }
            voiceList = voiceList?.advanced(by: 1)

            // Check for null terminator
            if voiceList?.pointee == nil {
                break
            }
        }

        return voices
    }

    /// Synthesize text to WAV file
    /// - Parameters:
    ///   - text: The text to synthesize
    ///   - outputPath: Path to save the WAV file
    ///   - voice: Optional voice to use
    ///   - options: Synthesis options
    /// - Throws: EspeakNGError if synthesis fails
    public func synthesizeToFile(
        _ text: String,
        outputPath: String,
        voice: Voice? = nil,
        options: SynthesisOptions = SynthesisOptions()
    ) throws {
        // Set output to WAV file
        let result = espeak_SetVoiceByName(voice?.identifier ?? "en")
        guard result == EE_OK else {
            throw EspeakNGError.voiceNotFound(name: voice?.identifier ?? "en")
        }

        espeak_SetParameter(espeakRATE, options.rate ?? 175, 0)
        espeak_SetParameter(espeakPITCH, options.pitch ?? 50, 0)
        espeak_SetParameter(espeakVOLUME, options.volume ?? 100, 0)

        // Note: File output requires reinitialization with AUDIO_OUTPUT_SYNCHRONOUS
        // and setting up proper file handling
        throw EspeakNGError.notImplemented(feature: "File synthesis - requires output callback")
    }

    /// Stop current speech synthesis
    public func stop() {
        guard isInitialized else { return }
        espeak_Cancel()
    }

    /// Check if espeak-ng is currently speaking
    /// - Returns: true if speaking, false otherwise
    public func isSpeaking() -> Bool {
        guard isInitialized else { return false }
        return espeak_IsPlaying() == 1
    }

    /// Terminate espeak-ng
    public func terminate() {
        guard isInitialized else { return }
        espeak_Terminate()
        isInitialized = false
    }

    private func ensureInitialized() throws {
        guard isInitialized else {
            throw EspeakNGError.notInitialized
        }
    }

    deinit {
        terminate()
    }
}

/// Audio output types for espeak-ng
public enum OutputType {
    case playback
    case synchronous
    case retrieval

    var rawValue: espeak_AUDIO_OUTPUT {
        switch self {
        case .playback: return AUDIO_OUTPUT_PLAYBACK
        case .synchronous: return AUDIO_OUTPUT_SYNCHRONOUS
        case .retrieval: return AUDIO_OUTPUT_RETRIEVAL
        }
    }
}
