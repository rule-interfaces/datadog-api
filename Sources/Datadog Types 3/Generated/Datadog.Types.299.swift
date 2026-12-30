public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionMetricQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionMetricQueryDefinition.DataSource
        public var name: String
        public var query: String
        public var aggregator: Datadog.FormulaAndFunctionMetricQueryDefinition.Aggregator?
        public var crossOrgUuids: [String]?
        public var semanticMode: Datadog.FormulaAndFunctionMetricQueryDefinition.SemanticMode?

        public init(
            name: String,
            query: String,
            aggregator: Datadog.FormulaAndFunctionMetricQueryDefinition.Aggregator? = nil,
            crossOrgUuids: [String]? = nil,
            semanticMode: Datadog.FormulaAndFunctionMetricQueryDefinition.SemanticMode? = nil
        ) {
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.semanticMode = semanticMode
            self.dataSource = .metrics
        }

        private init(
            dataSource: Datadog.FormulaAndFunctionMetricQueryDefinition.DataSource,
            name: String,
            query: String,
            aggregator: Datadog.FormulaAndFunctionMetricQueryDefinition.Aggregator?,
            crossOrgUuids: [String]?,
            semanticMode: Datadog.FormulaAndFunctionMetricQueryDefinition.SemanticMode?
        ) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.semanticMode = semanticMode
        }
    }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "sum": .sum
            case "last": .last
            case "area": .area
            case "l2norm": .l2norm
            case "percentile": .percentile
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
        case .area: "area"
        case .l2norm: "l2norm"
        case .percentile: "percentile"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition.SemanticMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "combined": .combined
            case "native": .native
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .combined: "combined"
        case .native: "native"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case min
        case max
        case sum
        case last
        case area
        case l2norm
        case percentile
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}

extension Datadog.FormulaAndFunctionMetricQueryDefinition {
    public enum SemanticMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combined
        case native
        case other(String)
    }
}
