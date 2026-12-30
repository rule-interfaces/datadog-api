public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit: Hashable, Sendable, JSON.Coded {
        public var overrideType: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit.OverrideType
        public var tagKey: String
        public var valueLimit: Int64?

        public init(overrideType: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit.OverrideType, tagKey: String, valueLimit: Int64? = nil) {
            self.overrideType = overrideType
            self.tagKey = tagKey
            self.valueLimit = valueLimit
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit.OverrideType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "limit_override": .limitOverride
            case "excluded": .excluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .limitOverride: "limit_override"
        case .excluded: "excluded"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit {
    public enum OverrideType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limitOverride
        case excluded
        case other(String)
    }
}
