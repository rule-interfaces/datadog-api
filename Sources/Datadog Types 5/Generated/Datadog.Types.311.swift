public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAggregateProcessorAggregationTiming: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming.TypeValue
        public var allowedLatenessSecs: Int64?

        public init(type: Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming.TypeValue, allowedLatenessSecs: Int64? = nil) {
            self.type = type
            self.allowedLatenessSecs = allowedLatenessSecs
        }
    }
}

extension Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system_time": .systemTime
            case "event_time": .eventTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .systemTime: "system_time"
        case .eventTime: "event_time"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case systemTime
        case eventTime
        case other(String)
    }
}
