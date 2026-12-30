public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabaseSource: Hashable, Sendable, JSON.Coded {
        public var engine: Datadog.ObservabilityPipelineDatabaseSourceEngine
        public var id: String
        public var queries: [Datadog.ObservabilityPipelineDatabaseSourceQuery]
        public let type: Datadog.ObservabilityPipelineDatabaseSource.TypeValue
        public var maxConnections: Int64?

        public init(engine: Datadog.ObservabilityPipelineDatabaseSourceEngine, id: String, queries: [Datadog.ObservabilityPipelineDatabaseSourceQuery], maxConnections: Int64? = nil) {
            self.engine = engine
            self.id = id
            self.queries = queries
            self.maxConnections = maxConnections
            self.type = .database
        }

        private init(
            engine: Datadog.ObservabilityPipelineDatabaseSourceEngine,
            id: String,
            queries: [Datadog.ObservabilityPipelineDatabaseSourceQuery],
            type: Datadog.ObservabilityPipelineDatabaseSource.TypeValue,
            maxConnections: Int64?
        ) {
            self.engine = engine
            self.id = id
            self.queries = queries
            self.type = type
            self.maxConnections = maxConnections
        }
    }
}

extension Datadog.ObservabilityPipelineDatabaseSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatabaseSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case database
    }
}
