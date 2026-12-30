public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationMetricQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.TimeseriesAnomalyInvestigationMetricQuery.DataSource
        public var name: String
        public var query: String
        public var aggregator: String?
        public var crossOrgUuids: [String]?

        public init(name: String, query: String, aggregator: String? = nil, crossOrgUuids: [String]? = nil) {
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
            self.dataSource = .metrics
        }

        private init(dataSource: Datadog.TimeseriesAnomalyInvestigationMetricQuery.DataSource, name: String, query: String, aggregator: String?, crossOrgUuids: [String]?) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.crossOrgUuids = crossOrgUuids
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationMetricQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationMetricQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
