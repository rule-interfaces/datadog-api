public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsQueryDefinitionQuery: Hashable, Sendable, JSON.Coded {
        public var aggregator: Datadog.CommitmentsQueryDefinitionQuery.Aggregator
        public var dataSource: Datadog.CommitmentsQueryDefinitionQuery.DataSource
        public var name: String
        public var query: String

        public init(aggregator: Datadog.CommitmentsQueryDefinitionQuery.Aggregator, dataSource: Datadog.CommitmentsQueryDefinitionQuery.DataSource, name: String, query: String) {
            self.aggregator = aggregator
            self.dataSource = dataSource
            self.name = name
            self.query = query
        }
    }
}

extension Datadog.CommitmentsQueryDefinitionQuery.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            case "min": .min
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsQueryDefinitionQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud_cost": .cloudCost
            case "metrics": .metrics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudCost: "cloud_cost"
        case .metrics: "metrics"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsQueryDefinitionQuery {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case min
        case max
        case other(String)
    }
}

extension Datadog.CommitmentsQueryDefinitionQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudCost
        case metrics
        case other(String)
    }
}
