public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode.Mode

        public init(mode: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode.Mode) {
            self.mode = mode
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact_fingerprint": .exactFingerprint
            case "probabilistic": .probabilistic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exactFingerprint: "exact_fingerprint"
        case .probabilistic: "probabilistic"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactFingerprint
        case probabilistic
        case other(String)
    }
}
