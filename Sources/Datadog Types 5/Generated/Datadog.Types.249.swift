public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClickhouseDestinationBatch: Hashable, Sendable, JSON.Coded {
        public var maxEvents: Int64?
        public var timeoutSecs: Int64?

        public init(maxEvents: Int64? = nil, timeoutSecs: Int64? = nil) {
            self.maxEvents = maxEvents
            self.timeoutSecs = timeoutSecs
        }
    }
}
