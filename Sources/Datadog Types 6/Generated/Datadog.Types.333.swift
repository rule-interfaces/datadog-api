public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.ProductAnalyticsFunnelCompute.Aggregation
        public var metric: Datadog.ProductAnalyticsFunnelCompute.Metric

        public init(aggregation: Datadog.ProductAnalyticsFunnelCompute.Aggregation, metric: Datadog.ProductAnalyticsFunnelCompute.Metric) {
            self.aggregation = aggregation
            self.metric = metric
        }
    }
}

extension Datadog.ProductAnalyticsFunnelCompute.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cardinality": .cardinality
            case "count": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardinality: "cardinality"
        case .count: "count"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsFunnelCompute.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "__dd.conversion": .ddConversion
            case "__dd.conversion_rate": .ddConversionRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddConversion: "__dd.conversion"
        case .ddConversionRate: "__dd.conversion_rate"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsFunnelCompute {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardinality
        case count
        case other(String)
    }
}

extension Datadog.ProductAnalyticsFunnelCompute {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddConversion
        case ddConversionRate
        case other(String)
    }
}
