public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCustomProcessorRemap: Hashable, Sendable, JSON.Coded {
        public var dropOnError: Bool
        public var include: String
        public var name: String
        public var source: String
        public var enabled: Bool?
        public var sample: String?

        public init(dropOnError: Bool, include: String, name: String, source: String, enabled: Bool? = nil, sample: String? = nil) {
            self.dropOnError = dropOnError
            self.include = include
            self.name = name
            self.source = source
            self.enabled = enabled
            self.sample = sample
        }
    }
}
