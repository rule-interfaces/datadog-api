public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDedupeProcessorCache: Hashable, Sendable, JSON.Coded {
        public var numEvents: Int64

        public init(numEvents: Int64) {
            self.numEvents = numEvents
        }
    }
}
