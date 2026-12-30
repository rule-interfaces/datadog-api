public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabaseSourceEngineAuth: Hashable, Sendable, JSON.Coded {
        public var strategy: Datadog.ObservabilityPipelineDatabaseSourceEngineAuth.Strategy
        public var credential: Datadog.ObservabilityPipelineDatabaseSourceEngineAuthCredential?

        public init(strategy: Datadog.ObservabilityPipelineDatabaseSourceEngineAuth.Strategy, credential: Datadog.ObservabilityPipelineDatabaseSourceEngineAuthCredential? = nil) {
            self.strategy = strategy
            self.credential = credential
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceEngineAuth.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sql": .sql
            case "entra_id": .entraId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sql: "sql"
        case .entraId: "entra_id"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceEngineAuth {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sql
        case entraId
        case other(String)
    }
}
