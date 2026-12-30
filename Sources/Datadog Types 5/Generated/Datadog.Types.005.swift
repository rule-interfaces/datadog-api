public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsListResponse: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var metrics: [String]?

        public init(from: String? = nil, metrics: [String]? = nil) {
            self.from = from
            self.metrics = metrics
        }
    }
}
