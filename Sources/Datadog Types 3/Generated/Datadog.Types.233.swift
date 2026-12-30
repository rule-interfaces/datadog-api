import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalJobQuery: Hashable, Sendable, JSON.Coded {
        @Named("additionalFilters")
        public var additionalFilters: String?
        public var aggregation: Datadog.HistoricalJobQuery.Aggregation?
        @Named("correlatedByFields")
        public var correlatedByFields: [String]?
        @Named("correlatedQueryIndex")
        public var correlatedQueryIndex: Int64?
        @Named("customQueryExtension")
        public var customQueryExtension: String?
        @Named("dataSource")
        public var dataSource: Datadog.HistoricalJobQuery.DataSource?
        @Named("datasetIds")
        public var datasetIds: [String]?
        @Named("datasetVersions")
        public var datasetVersions: [String: Int64]?
        @Named("distinctFields")
        public var distinctFields: [String]?
        @Named("groupByFields")
        public var groupByFields: [String]?
        @Named("hasOptionalGroupByFields")
        public var hasOptionalGroupByFields: Bool?
        public var index: String?
        public var indexes: [String]?
        public var metric: String?
        public var metrics: [String]?
        public var name: String?
        public var query: String?
        @Named("queryLanguage")
        public var queryLanguage: String?

        public init(
            additionalFilters: String? = nil,
            aggregation: Datadog.HistoricalJobQuery.Aggregation? = nil,
            correlatedByFields: [String]? = nil,
            correlatedQueryIndex: Int64? = nil,
            customQueryExtension: String? = nil,
            dataSource: Datadog.HistoricalJobQuery.DataSource? = nil,
            datasetIds: [String]? = nil,
            datasetVersions: [String: Int64]? = nil,
            distinctFields: [String]? = nil,
            groupByFields: [String]? = nil,
            hasOptionalGroupByFields: Bool? = nil,
            index: String? = nil,
            indexes: [String]? = nil,
            metric: String? = nil,
            metrics: [String]? = nil,
            name: String? = nil,
            query: String? = nil,
            queryLanguage: String? = nil
        ) {
            self.additionalFilters = additionalFilters
            self.aggregation = aggregation
            self.correlatedByFields = correlatedByFields
            self.correlatedQueryIndex = correlatedQueryIndex
            self.customQueryExtension = customQueryExtension
            self.dataSource = dataSource
            self.datasetIds = datasetIds
            self.datasetVersions = datasetVersions
            self.distinctFields = distinctFields
            self.groupByFields = groupByFields
            self.hasOptionalGroupByFields = hasOptionalGroupByFields
            self.index = index
            self.indexes = indexes
            self.metric = metric
            self.metrics = metrics
            self.name = name
            self.query = query
            self.queryLanguage = queryLanguage
        }
    }
}

extension Datadog.HistoricalJobQuery.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
            case "sum": .sum
            case "max": .max
            case "new_value": .newValue
            case "geo_data": .geoData
            case "event_count": .eventCount
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cardinality: "cardinality"
        case .sum: "sum"
        case .max: "max"
        case .newValue: "new_value"
        case .geoData: "geo_data"
        case .eventCount: "event_count"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.HistoricalJobQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "audit": .audit
            case "app_sec_spans": .appSecSpans
            case "spans": .spans
            case "security_runtime": .securityRuntime
            case "network": .network
            case "events": .events
            case "security_signals": .securitySignals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .audit: "audit"
        case .appSecSpans: "app_sec_spans"
        case .spans: "spans"
        case .securityRuntime: "security_runtime"
        case .network: "network"
        case .events: "events"
        case .securitySignals: "security_signals"
        case .other(let value): value
        }
    }
}

extension Datadog.HistoricalJobQuery {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
        case sum
        case max
        case newValue
        case geoData
        case eventCount
        case none
        case other(String)
    }
}

extension Datadog.HistoricalJobQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case audit
        case appSecSpans
        case spans
        case securityRuntime
        case network
        case events
        case securitySignals
        case other(String)
    }
}
