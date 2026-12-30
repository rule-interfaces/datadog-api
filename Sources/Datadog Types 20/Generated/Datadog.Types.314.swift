public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionEventQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.FormulaAndFunctionEventQueryDefinitionCompute
        public var dataSource: Datadog.FormulaAndFunctionEventQueryDefinition.DataSource
        public var name: String
        public var crossOrgUuids: [String]?
        public var groupBy: Datadog.FormulaAndFunctionEventQueryGroupByConfig?
        public var indexes: [String]?
        public var search: Datadog.FormulaAndFunctionEventQueryDefinitionSearch?
        public var storage: String?

        public init(
            compute: Datadog.FormulaAndFunctionEventQueryDefinitionCompute,
            dataSource: Datadog.FormulaAndFunctionEventQueryDefinition.DataSource,
            name: String,
            crossOrgUuids: [String]? = nil,
            groupBy: Datadog.FormulaAndFunctionEventQueryGroupByConfig? = nil,
            indexes: [String]? = nil,
            search: Datadog.FormulaAndFunctionEventQueryDefinitionSearch? = nil,
            storage: String? = nil
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.name = name
            self.crossOrgUuids = crossOrgUuids
            self.groupBy = groupBy
            self.indexes = indexes
            self.search = search
            self.storage = storage
        }
    }
}

extension Datadog.FormulaAndFunctionEventQueryDefinition.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "spans": .spans
            case "network": .network
            case "network_device_flows": .networkDeviceFlows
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
            case "errors": .errors
            case "llm_observability": .llmObservability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .spans: "spans"
        case .network: "network"
        case .networkDeviceFlows: "network_device_flows"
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
        case .errors: "errors"
        case .llmObservability: "llm_observability"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionEventQueryDefinition {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case network
        case networkDeviceFlows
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
        case errors
        case llmObservability
        case other(String)
    }
}
