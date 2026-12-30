public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsTimeseriesQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.EventsCompute
        public var dataSource: Datadog.EventsTimeseriesQuery.DataSource
        public var crossOrgUuids: [String]?
        public var groupBy: [Datadog.EventsGroupBy]?
        public var indexes: [String]?
        public var name: String?
        public var search: Datadog.EventsSearch?

        public init(
            compute: Datadog.EventsCompute,
            dataSource: Datadog.EventsTimeseriesQuery.DataSource,
            crossOrgUuids: [String]? = nil,
            groupBy: [Datadog.EventsGroupBy]? = nil,
            indexes: [String]? = nil,
            name: String? = nil,
            search: Datadog.EventsSearch? = nil
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.crossOrgUuids = crossOrgUuids
            self.groupBy = groupBy
            self.indexes = indexes
            self.name = name
            self.search = search
        }
    }
}

extension Datadog.EventsTimeseriesQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "spans": .spans
            case "network": .network
            case "rum": .rum
            case "security_signals": .securitySignals
            case "profiles": .profiles
            case "audit": .audit
            case "events": .events
            case "ci_tests": .ciTests
            case "ci_pipelines": .ciPipelines
            case "incident_analytics": .incidentAnalytics
            case "product_analytics": .productAnalytics
            case "on_call_events": .onCallEvents
            case "dora": .dora
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .spans: "spans"
        case .network: "network"
        case .rum: "rum"
        case .securitySignals: "security_signals"
        case .profiles: "profiles"
        case .audit: "audit"
        case .events: "events"
        case .ciTests: "ci_tests"
        case .ciPipelines: "ci_pipelines"
        case .incidentAnalytics: "incident_analytics"
        case .productAnalytics: "product_analytics"
        case .onCallEvents: "on_call_events"
        case .dora: "dora"
        case .other(let value): value
        }
    }
}

extension Datadog.EventsTimeseriesQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case network
        case rum
        case securitySignals
        case profiles
        case audit
        case events
        case ciTests
        case ciPipelines
        case incidentAnalytics
        case productAnalytics
        case onCallEvents
        case dora
        case other(String)
    }
}
