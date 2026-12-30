public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineReduceProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var groupBy: [String]
        public var id: String
        public var include: String
        public var mergeStrategies: [Datadog.ObservabilityPipelineReduceProcessorMergeStrategy]
        public let type: Datadog.ObservabilityPipelineReduceProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, groupBy: [String], id: String, include: String, mergeStrategies: [Datadog.ObservabilityPipelineReduceProcessorMergeStrategy], displayName: String? = nil) {
            self.enabled = enabled
            self.groupBy = groupBy
            self.id = id
            self.include = include
            self.mergeStrategies = mergeStrategies
            self.displayName = displayName
            self.type = .reduce
        }

        private init(
            enabled: Bool,
            groupBy: [String],
            id: String,
            include: String,
            mergeStrategies: [Datadog.ObservabilityPipelineReduceProcessorMergeStrategy],
            type: Datadog.ObservabilityPipelineReduceProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.groupBy = groupBy
            self.id = id
            self.include = include
            self.mergeStrategies = mergeStrategies
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineReduceProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineReduceProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reduce
    }
}
