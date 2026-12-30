public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplitArrayProcessor: Hashable, Sendable, JSON.Coded {
        public var arrays: [Datadog.ObservabilityPipelineSplitArrayProcessorArrayConfig]
        public var enabled: Bool
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineSplitArrayProcessor.TypeValue
        public var displayName: String?

        public init(arrays: [Datadog.ObservabilityPipelineSplitArrayProcessorArrayConfig], enabled: Bool, id: String, include: String, displayName: String? = nil) {
            self.arrays = arrays
            self.enabled = enabled
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .splitArray
        }

        private init(
            arrays: [Datadog.ObservabilityPipelineSplitArrayProcessorArrayConfig],
            enabled: Bool,
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineSplitArrayProcessor.TypeValue,
            displayName: String?
        ) {
            self.arrays = arrays
            self.enabled = enabled
            self.id = id
            self.include = include
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineSplitArrayProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSplitArrayProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splitArray = "split_array"
    }
}
