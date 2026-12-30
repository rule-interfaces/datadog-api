public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryTimeWindow: Hashable, Sendable, JSON.Coded {
        public var fromTimestamp: Int64
        public var toTimestamp: Int64

        public init(fromTimestamp: Int64, toTimestamp: Int64) {
            self.fromTimestamp = fromTimestamp
            self.toTimestamp = toTimestamp
        }
    }
}
