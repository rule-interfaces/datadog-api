public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMappingCustomLookup: Hashable, Sendable, JSON.Coded {
        public var `default`: JSON?
        public var table: [Datadog.ObservabilityPipelineOcsfMappingCustomLookupTableEntry]?

        public init(default: JSON? = nil, table: [Datadog.ObservabilityPipelineOcsfMappingCustomLookupTableEntry]? = nil) {
            self.`default` = `default`
            self.table = table
        }
    }
}
