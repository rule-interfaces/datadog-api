public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var points: [[Double?]]
        public var host: String?
        public var interval: Int64?
        public var tags: [String]?
        public var type: String?

        public init(metric: String, points: [[Double?]], host: String? = nil, interval: Int64? = nil, tags: [String]? = nil, type: String? = nil) {
            self.metric = metric
            self.points = points
            self.host = host
            self.interval = interval
            self.tags = tags
            self.type = type
        }
    }
}
