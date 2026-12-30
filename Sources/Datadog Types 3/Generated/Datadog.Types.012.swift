public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostTotals: Hashable, Sendable, JSON.Coded {
        public var totalActive: Int64?
        public var totalUp: Int64?

        public init(totalActive: Int64? = nil, totalUp: Int64? = nil) {
            self.totalActive = totalActive
            self.totalUp = totalUp
        }
    }
}
