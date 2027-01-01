public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var token: String
        public var total: Int64

        public init(count: Int64, token: String, total: Int64) {
            self.count = count
            self.token = token
            self.total = total
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricPoint: Hashable, Sendable, JSON.Coded {
        public var timestamp: Int64?
        public var value: Double?

        public init(timestamp: Int64? = nil, value: Double? = nil) {
            self.timestamp = timestamp
            self.value = value
        }
    }
}
