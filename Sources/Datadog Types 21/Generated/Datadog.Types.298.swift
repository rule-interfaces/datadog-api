public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabaseSourceEngine: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.ObservabilityPipelineDatabaseSourceEngine.TypeValue
        public var auth: Datadog.ObservabilityPipelineDatabaseSourceEngineAuth?
        public var connectionStringKey: String?

        public init(type: Datadog.ObservabilityPipelineDatabaseSourceEngine.TypeValue, auth: Datadog.ObservabilityPipelineDatabaseSourceEngineAuth? = nil, connectionStringKey: String? = nil) {
            self.type = type
            self.auth = auth
            self.connectionStringKey = connectionStringKey
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceEngine.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mysql": .mysql
            case "mssql": .mssql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mysql: "mysql"
        case .mssql: "mssql"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceEngine {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mysql
        case mssql
        case other(String)
    }
}
