public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit: Hashable, Sendable, JSON.Coded {
        public var metricName: String
        public var overrideType: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.OverrideType
        public var limitExceededAction: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.LimitExceededAction?
        public var perTagLimits: [Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit]?
        public var valueLimit: Int64?

        public init(
            metricName: String,
            overrideType: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.OverrideType,
            limitExceededAction: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.LimitExceededAction? = nil,
            perTagLimits: [Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerTagLimit]? = nil,
            valueLimit: Int64? = nil
        ) {
            self.metricName = metricName
            self.overrideType = overrideType
            self.limitExceededAction = limitExceededAction
            self.perTagLimits = perTagLimits
            self.valueLimit = valueLimit
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.LimitExceededAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop_tag": .dropTag
            case "drop_event": .dropEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropTag: "drop_tag"
        case .dropEvent: "drop_event"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit.OverrideType {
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

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit {
    public enum LimitExceededAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropTag
        case dropEvent
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit {
    public enum OverrideType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limitOverride
        case excluded
        case other(String)
    }
}
