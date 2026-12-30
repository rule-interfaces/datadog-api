public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAggregateProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var intervalSecs: Int64
        public var mode: Datadog.ObservabilityPipelineAggregateProcessor.Mode
        public let type: Datadog.ObservabilityPipelineAggregateProcessor.TypeValue
        public var aggregationTiming: Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming?
        public var displayName: String?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            intervalSecs: Int64,
            mode: Datadog.ObservabilityPipelineAggregateProcessor.Mode,
            aggregationTiming: Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming? = nil,
            displayName: String? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.intervalSecs = intervalSecs
            self.mode = mode
            self.aggregationTiming = aggregationTiming
            self.displayName = displayName
            self.type = .aggregate
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            intervalSecs: Int64,
            mode: Datadog.ObservabilityPipelineAggregateProcessor.Mode,
            type: Datadog.ObservabilityPipelineAggregateProcessor.TypeValue,
            aggregationTiming: Datadog.ObservabilityPipelineAggregateProcessorAggregationTiming?,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.intervalSecs = intervalSecs
            self.mode = mode
            self.type = type
            self.aggregationTiming = aggregationTiming
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineAggregateProcessor.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "sum": .sum
            case "latest": .latest
            case "count": .count
            case "max": .max
            case "min": .min
            case "mean": .mean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .sum: "sum"
        case .latest: "latest"
        case .count: "count"
        case .max: "max"
        case .min: "min"
        case .mean: "mean"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAggregateProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAggregateProcessor {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case sum
        case latest
        case count
        case max
        case min
        case mean
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineAggregateProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregate
    }
}
