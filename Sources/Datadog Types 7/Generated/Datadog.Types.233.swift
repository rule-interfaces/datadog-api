public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingRelatedSignals: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var lookback: Int64?

        public init(query: String, lookback: Int64? = nil) {
            self.query = query
            self.lookback = lookback
        }
    }
}
