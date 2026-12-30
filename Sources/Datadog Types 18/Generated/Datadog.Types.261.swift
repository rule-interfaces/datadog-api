public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineTagCardinalityLimitProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var limitExceededAction: Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.LimitExceededAction
        public var trackingMode: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode
        public let type: Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.TypeValue
        public var valueLimit: Int64
        public var displayName: String?
        public var perMetricLimits: [Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit]?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            limitExceededAction: Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.LimitExceededAction,
            trackingMode: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode,
            valueLimit: Int64,
            displayName: String? = nil,
            perMetricLimits: [Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit]? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.limitExceededAction = limitExceededAction
            self.trackingMode = trackingMode
            self.valueLimit = valueLimit
            self.displayName = displayName
            self.perMetricLimits = perMetricLimits
            self.type = .tagCardinalityLimit
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            limitExceededAction: Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.LimitExceededAction,
            trackingMode: Datadog.ObservabilityPipelineTagCardinalityLimitProcessorTrackingMode,
            type: Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.TypeValue,
            valueLimit: Int64,
            displayName: String?,
            perMetricLimits: [Datadog.ObservabilityPipelineTagCardinalityLimitProcessorPerMetricLimit]?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.limitExceededAction = limitExceededAction
            self.trackingMode = trackingMode
            self.type = type
            self.valueLimit = valueLimit
            self.displayName = displayName
            self.perMetricLimits = perMetricLimits
        }
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.LimitExceededAction {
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

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessor {
    public enum LimitExceededAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropTag
        case dropEvent
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineTagCardinalityLimitProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagCardinalityLimit = "tag_cardinality_limit"
    }
}
