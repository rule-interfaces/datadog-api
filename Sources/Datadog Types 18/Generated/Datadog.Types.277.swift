public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMappingCustomFieldMapping: Hashable, Sendable, JSON.Coded {
        public var dest: String
        public var `default`: JSON?
        public var lookup: Datadog.ObservabilityPipelineOcsfMappingCustomLookup?
        public var source: JSON?
        public var sources: JSON?
        public var value: JSON?

        public init(dest: String, default: JSON? = nil, lookup: Datadog.ObservabilityPipelineOcsfMappingCustomLookup? = nil, source: JSON? = nil, sources: JSON? = nil, value: JSON? = nil) {
            self.dest = dest
            self.`default` = `default`
            self.lookup = lookup
            self.source = source
            self.sources = sources
            self.value = value
        }
    }
}
