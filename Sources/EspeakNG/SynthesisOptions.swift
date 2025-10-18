import Foundation

/// Options for speech synthesis
public struct SynthesisOptions {

    /// Speech rate (words per minute). Default is 175.
    /// Typical range: 80-450
    public var rate: Int32?

    /// Pitch adjustment. Default is 50.
    /// Range: 0-99
    public var pitch: Int32?

    /// Volume. Default is 100.
    /// Range: 0-200
    public var volume: Int32?

    /// Word gap (pause between words in 10ms units)
    public var wordGap: Int32?

    /// Capital letters emphasis
    /// 0=none, 1=sound, 2=spelling, other values are pitch increase
    public var capitals: Int32?

    public init(
        rate: Int32? = nil,
        pitch: Int32? = nil,
        volume: Int32? = nil,
        wordGap: Int32? = nil,
        capitals: Int32? = nil
    ) {
        self.rate = rate
        self.pitch = pitch
        self.volume = volume
        self.wordGap = wordGap
        self.capitals = capitals
    }
}

extension SynthesisOptions {
    /// Default options (using espeak-ng defaults)
    public static let `default` = SynthesisOptions()

    /// Slow speech
    public static let slow = SynthesisOptions(rate: 120, pitch: 50, volume: 100)

    /// Fast speech
    public static let fast = SynthesisOptions(rate: 250, pitch: 50, volume: 100)

    /// Quiet speech
    public static let quiet = SynthesisOptions(rate: 175, pitch: 50, volume: 50)

    /// Loud speech
    public static let loud = SynthesisOptions(rate: 175, pitch: 50, volume: 150)

    /// High pitch
    public static let highPitch = SynthesisOptions(rate: 175, pitch: 80, volume: 100)

    /// Low pitch
    public static let lowPitch = SynthesisOptions(rate: 175, pitch: 20, volume: 100)
}
