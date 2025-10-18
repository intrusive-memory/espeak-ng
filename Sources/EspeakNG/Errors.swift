import Foundation

/// Errors that can occur when using espeak-ng
public enum EspeakNGError: Error, LocalizedError {

    /// espeak-ng failed to initialize
    case initializationFailed(code: Int32)

    /// espeak-ng is not initialized
    case notInitialized

    /// Speech synthesis failed
    case synthesisFailed(code: espeak_ERROR)

    /// Requested voice not found
    case voiceNotFound(name: String)

    /// Feature not yet implemented
    case notImplemented(feature: String)

    /// Invalid parameter
    case invalidParameter(String)

    /// Internal espeak-ng error
    case internalError(String)

    public var errorDescription: String? {
        switch self {
        case .initializationFailed(let code):
            return "Failed to initialize espeak-ng with code: \(code)"
        case .notInitialized:
            return "espeak-ng is not initialized. Call initialize() first."
        case .synthesisFailed(let code):
            return "Speech synthesis failed with error code: \(code)"
        case .voiceNotFound(let name):
            return "Voice '\(name)' not found"
        case .notImplemented(let feature):
            return "Feature not yet implemented: \(feature)"
        case .invalidParameter(let message):
            return "Invalid parameter: \(message)"
        case .internalError(let message):
            return "Internal espeak-ng error: \(message)"
        }
    }
}
