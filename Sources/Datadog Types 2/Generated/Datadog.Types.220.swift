public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineAggregationKeyProcessor: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public let type: Datadog.EventPipelineAggregationKeyProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var overwriteExisting: Bool?

        public init(sources: [String], isEnabled: Bool? = nil, name: String? = nil, overwriteExisting: Bool? = nil) {
            self.sources = sources
            self.isEnabled = isEnabled
            self.name = name
            self.overwriteExisting = overwriteExisting
            self.type = .aggregationKeyProcessor
        }

        private init(sources: [String], type: Datadog.EventPipelineAggregationKeyProcessor.TypeValue, isEnabled: Bool?, name: String?, overwriteExisting: Bool?) {
            self.sources = sources
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.overwriteExisting = overwriteExisting
        }
    }
}

extension Datadog.EventPipelineAggregationKeyProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineAggregationKeyProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregationKeyProcessor = "aggregation-key-processor"
    }
}
