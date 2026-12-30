public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var metric: Datadog.ProductAnalyticsRetentionCompute.Metric

        public init(aggregation: String, metric: Datadog.ProductAnalyticsRetentionCompute.Metric) {
            self.aggregation = aggregation
            self.metric = metric
        }
    }
}

extension Datadog.ProductAnalyticsRetentionCompute.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "__dd.retention": .ddRetention
            case "__dd.retention_rate": .ddRetentionRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddRetention: "__dd.retention"
        case .ddRetentionRate: "__dd.retention_rate"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionCompute {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddRetention
        case ddRetentionRate
        case other(String)
    }
}
