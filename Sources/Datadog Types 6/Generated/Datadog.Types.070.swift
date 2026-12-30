public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchResponseMeta: Hashable, Sendable, JSON.Coded {
        public var totalReceived: Int64?
        public var totalUpdated: Int64?

        public init(totalReceived: Int64? = nil, totalUpdated: Int64? = nil) {
            self.totalReceived = totalReceived
            self.totalUpdated = totalUpdated
        }
    }
}
