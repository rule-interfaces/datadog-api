public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessTimeseriesQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ProcessTimeseriesQuery.DataSource
        public var metric: String
        public var name: String
        public var crossOrgUuids: [String]?
        public var isNormalizedCpu: Bool?
        public var limit: Int64?
        public var sort: Datadog.ProcessTimeseriesQuery.Sort?
        public var tagFilters: [String]?
        public var textFilter: String?

        public init(
            metric: String,
            name: String,
            crossOrgUuids: [String]? = nil,
            isNormalizedCpu: Bool? = nil,
            limit: Int64? = nil,
            sort: Datadog.ProcessTimeseriesQuery.Sort? = nil,
            tagFilters: [String]? = nil,
            textFilter: String? = nil
        ) {
            self.metric = metric
            self.name = name
            self.crossOrgUuids = crossOrgUuids
            self.isNormalizedCpu = isNormalizedCpu
            self.limit = limit
            self.sort = sort
            self.tagFilters = tagFilters
            self.textFilter = textFilter
            self.dataSource = .process
        }

        private init(
            dataSource: Datadog.ProcessTimeseriesQuery.DataSource,
            metric: String,
            name: String,
            crossOrgUuids: [String]?,
            isNormalizedCpu: Bool?,
            limit: Int64?,
            sort: Datadog.ProcessTimeseriesQuery.Sort?,
            tagFilters: [String]?,
            textFilter: String?
        ) {
            self.dataSource = dataSource
            self.metric = metric
            self.name = name
            self.crossOrgUuids = crossOrgUuids
            self.isNormalizedCpu = isNormalizedCpu
            self.limit = limit
            self.sort = sort
            self.tagFilters = tagFilters
            self.textFilter = textFilter
        }
    }
}

extension Datadog.ProcessTimeseriesQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ProcessTimeseriesQuery.Sort {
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

extension Datadog.ProcessTimeseriesQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case process
    }
}

extension Datadog.ProcessTimeseriesQuery {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
