public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionProcessQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.FormulaAndFunctionProcessQueryDefinition.DataSource
        public var metric: String
        public var name: String
        public var aggregator: Datadog.FormulaAndFunctionProcessQueryDefinition.Aggregator?
        public var crossOrgUuids: [String]?
        public var isNormalizedCpu: Bool?
        public var limit: Int64?
        public var sort: Datadog.FormulaAndFunctionProcessQueryDefinition.Sort?
        public var tagFilters: [String]?
        public var textFilter: String?

        public init(
            dataSource: Datadog.FormulaAndFunctionProcessQueryDefinition.DataSource,
            metric: String,
            name: String,
            aggregator: Datadog.FormulaAndFunctionProcessQueryDefinition.Aggregator? = nil,
            crossOrgUuids: [String]? = nil,
            isNormalizedCpu: Bool? = nil,
            limit: Int64? = nil,
            sort: Datadog.FormulaAndFunctionProcessQueryDefinition.Sort? = nil,
            tagFilters: [String]? = nil,
            textFilter: String? = nil
        ) {
            self.dataSource = dataSource
            self.metric = metric
            self.name = name
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.isNormalizedCpu = isNormalizedCpu
            self.limit = limit
            self.sort = sort
            self.tagFilters = tagFilters
            self.textFilter = textFilter
        }
    }
}

extension Datadog.FormulaAndFunctionProcessQueryDefinition.Aggregator {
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

extension Datadog.FormulaAndFunctionProcessQueryDefinition.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "process": .process
            case "container": .container
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .process: "process"
        case .container: "container"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionProcessQueryDefinition.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionProcessQueryDefinition {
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

extension Datadog.FormulaAndFunctionProcessQueryDefinition {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case process
        case container
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionProcessQueryDefinition {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
