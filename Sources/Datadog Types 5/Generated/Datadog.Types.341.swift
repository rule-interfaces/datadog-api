public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFieldEventLookup: Hashable, Sendable, JSON.Coded {
        public var event: String

        public init(event: String) {
            self.event = event
        }
    }
}
