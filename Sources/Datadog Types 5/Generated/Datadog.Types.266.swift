public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineThrottleProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var threshold: Int64
        public let type: Datadog.ObservabilityPipelineThrottleProcessor.TypeValue
        public var window: Double
        public var displayName: String?
        public var groupBy: [String]?

        public init(enabled: Bool, id: String, include: String, threshold: Int64, window: Double, displayName: String? = nil, groupBy: [String]? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.threshold = threshold
            self.window = window
            self.displayName = displayName
            self.groupBy = groupBy
            self.type = .throttle
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            threshold: Int64,
            type: Datadog.ObservabilityPipelineThrottleProcessor.TypeValue,
            window: Double,
            displayName: String?,
            groupBy: [String]?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.threshold = threshold
            self.type = type
            self.window = window
            self.displayName = displayName
            self.groupBy = groupBy
        }
    }
}

extension Datadog.ObservabilityPipelineThrottleProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineThrottleProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case throttle
    }
}
