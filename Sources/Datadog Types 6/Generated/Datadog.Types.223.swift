public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessScalarQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ProcessScalarQuery.DataSource
        public var metric: String
        public var name: String
        public var aggregator: Datadog.ProcessScalarQuery.Aggregator?
        public var crossOrgUuids: [String]?
        public var isNormalizedCpu: Bool?
        public var limit: Int64?
        public var sort: Datadog.ProcessScalarQuery.Sort?
        public var tagFilters: [String]?
        public var textFilter: String?

        public init(
            metric: String,
            name: String,
            aggregator: Datadog.ProcessScalarQuery.Aggregator? = nil,
            crossOrgUuids: [String]? = nil,
            isNormalizedCpu: Bool? = nil,
            limit: Int64? = nil,
            sort: Datadog.ProcessScalarQuery.Sort? = nil,
            tagFilters: [String]? = nil,
            textFilter: String? = nil
        ) {
            self.metric = metric
            self.name = name
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.isNormalizedCpu = isNormalizedCpu
            self.limit = limit
            self.sort = sort
            self.tagFilters = tagFilters
            self.textFilter = textFilter
            self.dataSource = .process
        }

        private init(
            dataSource: Datadog.ProcessScalarQuery.DataSource,
            metric: String,
            name: String,
            aggregator: Datadog.ProcessScalarQuery.Aggregator?,
            crossOrgUuids: [String]?,
            isNormalizedCpu: Bool?,
            limit: Int64?,
            sort: Datadog.ProcessScalarQuery.Sort?,
            tagFilters: [String]?,
            textFilter: String?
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

extension Datadog.ProcessScalarQuery.Aggregator {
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

extension Datadog.ProcessScalarQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ProcessScalarQuery.Sort {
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

extension Datadog.ProcessScalarQuery {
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

extension Datadog.ProcessScalarQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case process
    }
}

extension Datadog.ProcessScalarQuery {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
