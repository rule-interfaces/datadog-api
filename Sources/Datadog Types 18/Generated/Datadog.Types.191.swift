public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionEventQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute
        public var dataSource: Datadog.MonitorFormulaAndFunctionEventQueryDefinition.DataSource
        public var name: String
        public var groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]?
        public var indexes: [String]?
        public var search: Datadog.MonitorFormulaAndFunctionEventQueryDefinitionSearch?

        public init(
            compute: Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute,
            dataSource: Datadog.MonitorFormulaAndFunctionEventQueryDefinition.DataSource,
            name: String,
            groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]? = nil,
            indexes: [String]? = nil,
            search: Datadog.MonitorFormulaAndFunctionEventQueryDefinitionSearch? = nil
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.name = name
            self.groupBy = groupBy
            self.indexes = indexes
            self.search = search
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionEventQueryDefinition.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rum": .rum
            case "ci_pipelines": .ciPipelines
            case "ci_tests": .ciTests
            case "audit": .audit
            case "events": .events
            case "logs": .logs
            case "spans": .spans
            case "database_queries": .databaseQueries
            case "network": .network
            case "network_path": .networkPath
            case "llm_observability": .llmObservability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rum: "rum"
        case .ciPipelines: "ci_pipelines"
        case .ciTests: "ci_tests"
        case .audit: "audit"
        case .events: "events"
        case .logs: "logs"
        case .spans: "spans"
        case .databaseQueries: "database_queries"
        case .network: "network"
        case .networkPath: "network_path"
        case .llmObservability: "llm_observability"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionEventQueryDefinition {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rum
        case ciPipelines
        case ciTests
        case audit
        case events
        case logs
        case spans
        case databaseQueries
        case network
        case networkPath
        case llmObservability
        case other(String)
    }
}
