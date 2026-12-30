public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionCostQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.MonitorFormulaAndFunctionCostQueryDefinition.DataSource
        public var name: String
        public var query: String
        public var aggregator: Datadog.MonitorFormulaAndFunctionCostQueryDefinition.Aggregator?

        public init(
            dataSource: Datadog.MonitorFormulaAndFunctionCostQueryDefinition.DataSource,
            name: String,
            query: String,
            aggregator: Datadog.MonitorFormulaAndFunctionCostQueryDefinition.Aggregator? = nil
        ) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.aggregator = aggregator
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionCostQueryDefinition.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "sum": .sum
            case "max": .max
            case "min": .min
            case "last": .last
            case "area": .area
            case "l2norm": .l2norm
            case "percentile": .percentile
            case "stddev": .stddev
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .sum: "sum"
        case .max: "max"
        case .min: "min"
        case .last: "last"
        case .area: "area"
        case .l2norm: "l2norm"
        case .percentile: "percentile"
        case .stddev: "stddev"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionCostQueryDefinition.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud_cost": .cloudCost
            case "datadog_usage": .datadogUsage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudCost: "cloud_cost"
        case .datadogUsage: "datadog_usage"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionCostQueryDefinition {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case sum
        case max
        case min
        case last
        case area
        case l2norm
        case percentile
        case stddev
        case other(String)
    }
}

extension Datadog.MonitorFormulaAndFunctionCostQueryDefinition {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudCost
        case datadogUsage
        case other(String)
    }
}
