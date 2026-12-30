public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionMetricsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.DataSource
        public var query: String
        public var aggregator: Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.Aggregator?
        public var name: String?

        public init(
            dataSource: Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.DataSource,
            query: String,
            aggregator: Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.Aggregator? = nil,
            name: String? = nil
        ) {
            self.dataSource = dataSource
            self.query = query
            self.aggregator = aggregator
            self.name = name
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "last": .last
            case "mean": .mean
            case "area": .area
            case "l2norm": .l2norm
            case "percentile": .percentile
            case "stddev": .stddev
            case "count_unique": .countUnique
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
        case .mean: "mean"
        case .area: "area"
        case .l2norm: "l2norm"
        case .percentile: "percentile"
        case .stddev: "stddev"
        case .countUnique: "count_unique"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metrics": .metrics
            case "cloud_cost": .cloudCost
            case "datadog_usage": .datadogUsage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metrics: "metrics"
        case .cloudCost: "cloud_cost"
        case .datadogUsage: "datadog_usage"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case min
        case max
        case sum
        case last
        case mean
        case area
        case l2norm
        case percentile
        case stddev
        case countUnique
        case other(String)
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metrics
        case cloudCost
        case datadogUsage
        case other(String)
    }
}
