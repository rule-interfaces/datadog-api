public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerScalarQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ContainerScalarQuery.DataSource
        public var metric: String
        public var name: String
        public var aggregator: Datadog.ContainerScalarQuery.Aggregator?
        public var crossOrgUuids: [String]?
        public var isNormalizedCpu: Bool?
        public var limit: Int64?
        public var sort: Datadog.ContainerScalarQuery.Sort?
        public var tagFilters: [String]?
        public var textFilter: String?

        public init(
            metric: String,
            name: String,
            aggregator: Datadog.ContainerScalarQuery.Aggregator? = nil,
            crossOrgUuids: [String]? = nil,
            isNormalizedCpu: Bool? = nil,
            limit: Int64? = nil,
            sort: Datadog.ContainerScalarQuery.Sort? = nil,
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
            self.dataSource = .container
        }

        private init(
            dataSource: Datadog.ContainerScalarQuery.DataSource,
            metric: String,
            name: String,
            aggregator: Datadog.ContainerScalarQuery.Aggregator?,
            crossOrgUuids: [String]?,
            isNormalizedCpu: Bool?,
            limit: Int64?,
            sort: Datadog.ContainerScalarQuery.Sort?,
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

extension Datadog.ContainerScalarQuery.Aggregator {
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

extension Datadog.ContainerScalarQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ContainerScalarQuery.Sort {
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

extension Datadog.ContainerScalarQuery {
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

extension Datadog.ContainerScalarQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case container
    }
}

extension Datadog.ContainerScalarQuery {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
