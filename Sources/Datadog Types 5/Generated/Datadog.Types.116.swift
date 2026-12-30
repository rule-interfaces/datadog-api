public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSearchCountItem: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var name: JSON?

        public init(count: Int64? = nil, name: JSON? = nil) {
            self.count = count
            self.name = name
        }
    }
}
