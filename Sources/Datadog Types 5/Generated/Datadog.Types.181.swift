public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsTimeseriesQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.MetricsTimeseriesQuery.DataSource
        public var query: String
        public var crossOrgUuids: [String]?
        public var name: String?

        public init(dataSource: Datadog.MetricsTimeseriesQuery.DataSource, query: String, crossOrgUuids: [String]? = nil, name: String? = nil) {
            self.dataSource = dataSource
            self.query = query
            self.crossOrgUuids = crossOrgUuids
            self.name = name
        }
    }
}

extension Datadog.MetricsTimeseriesQuery.DataSource {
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

extension Datadog.MetricsTimeseriesQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metrics
        case cloudCost
        case other(String)
    }
}
