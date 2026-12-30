public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsScalarQuery: Hashable, Sendable, JSON.Coded {
        public var aggregator: Datadog.MetricsScalarQuery.Aggregator
        public var dataSource: Datadog.MetricsScalarQuery.DataSource
        public var query: String
        public var crossOrgUuids: [String]?
        public var name: String?

        public init(aggregator: Datadog.MetricsScalarQuery.Aggregator, dataSource: Datadog.MetricsScalarQuery.DataSource, query: String, crossOrgUuids: [String]? = nil, name: String? = nil) {
            self.aggregator = aggregator
            self.dataSource = dataSource
            self.query = query
            self.crossOrgUuids = crossOrgUuids
            self.name = name
        }
    }
}

extension Datadog.MetricsScalarQuery.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "last": .last
            case "percentile": .percentile
            case "mean": .mean
            case "l2norm": .l2norm
            case "area": .area
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .sum: "sum"
        case .last: "last"
        case .percentile: "percentile"
        case .mean: "mean"
        case .l2norm: "l2norm"
        case .area: "area"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricsScalarQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metrics": .metrics
            case "cloud_cost": .cloudCost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metrics: "metrics"
        case .cloudCost: "cloud_cost"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricsScalarQuery {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case min
        case max
        case sum
        case last
        case percentile
        case mean
        case l2norm
        case area
        case other(String)
    }
}

extension Datadog.MetricsScalarQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metrics
        case cloudCost
        case other(String)
    }
}
