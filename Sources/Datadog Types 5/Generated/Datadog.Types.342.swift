public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFieldVrlLookup: Hashable, Sendable, JSON.Coded {
        public var vrl: String

        public init(vrl: String) {
            self.vrl = vrl
        }
    }
}
