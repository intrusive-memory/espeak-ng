import Foundation
import CEspeakNG

/// Represents a voice in espeak-ng
public struct Voice: Equatable, Hashable {

    /// Unique identifier for the voice
    public let identifier: String

    /// Human-readable name of the voice
    public let name: String

    /// Language code (e.g., "en", "es", "fr")
    public let languages: String?

    /// Gender of the voice
    public let gender: Gender?

    /// Age of the voice
    public let age: Int?

    public init(
        identifier: String,
        name: String,
        languages: String? = nil,
        gender: Gender? = nil,
        age: Int? = nil
    ) {
        self.identifier = identifier
        self.name = name
        self.languages = languages
        self.gender = gender
        self.age = age
    }

    /// Initialize from espeak_VOICE structure
    init?(from espeakVoice: UnsafePointer<espeak_VOICE>) {
        guard let namePtr = espeakVoice.pointee.name,
              let identifierPtr = espeakVoice.pointee.identifier else {
            return nil
        }

        self.name = String(cString: namePtr)
        self.identifier = String(cString: identifierPtr)

        if let langPtr = espeakVoice.pointee.languages {
            self.languages = String(cString: langPtr)
        } else {
            self.languages = nil
        }

        self.gender = Gender(rawValue: Int(espeakVoice.pointee.gender))
        self.age = Int(espeakVoice.pointee.age)
    }

    /// Voice gender
    public enum Gender: Int {
        case notSpecified = 0
        case male = 1
        case female = 2
    }
}

extension Voice {
    /// Commonly used voices
    public static let english_US = Voice(
        identifier: "en-us",
        name: "English (US)",
        languages: "en",
        gender: .notSpecified
    )

    public static let english_GB = Voice(
        identifier: "en-gb",
        name: "English (GB)",
        languages: "en",
        gender: .notSpecified
    )

    public static let spanish = Voice(
        identifier: "es",
        name: "Spanish",
        languages: "es",
        gender: .notSpecified
    )

    public static let french = Voice(
        identifier: "fr",
        name: "French",
        languages: "fr",
        gender: .notSpecified
    )

    public static let german = Voice(
        identifier: "de",
        name: "German",
        languages: "de",
        gender: .notSpecified
    )
}
