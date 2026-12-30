public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionCloudCostQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionCloudCostQueryDefinition.DataSource
        public var name: String
        public var query: String
        public var aggregator: Datadog.FormulaAndFunctionCloudCostQueryDefinition.Aggregator?
        public var crossOrgUuids: [String]?

        public init(name: String, query: String, aggregator: Datadog.FormulaAndFunctionCloudCostQueryDefinition.Aggregator? = nil, crossOrgUuids: [String]? = nil) {
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.dataSource = .cloudCost
        }

        private init(
            dataSource: Datadog.FormulaAndFunctionCloudCostQueryDefinition.DataSource,
            name: String,
            query: String,
            aggregator: Datadog.FormulaAndFunctionCloudCostQueryDefinition.Aggregator?,
            crossOrgUuids: [String]?
        ) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
        }
    }
}

extension Datadog.FormulaAndFunctionCloudCostQueryDefinition.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "last": .last
            case "max": .max
            case "min": .min
            case "sum": .sum
            case "percentile": .percentile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .last: "last"
        case .max: "max"
        case .min: "min"
        case .sum: "sum"
        case .percentile: "percentile"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionCloudCostQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionCloudCostQueryDefinition {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case last
        case max
        case min
        case sum
        case percentile
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionCloudCostQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudCost = "cloud_cost"
    }
}
