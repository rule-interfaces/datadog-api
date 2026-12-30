public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabaseSourceQuery: Hashable, Sendable, JSON.Coded {
        public var execution: Datadog.ObservabilityPipelineDatabaseSourceQueryExecution
        public var filePath: String
        public var name: String
        public var schedule: String

        public init(execution: Datadog.ObservabilityPipelineDatabaseSourceQueryExecution, filePath: String, name: String, schedule: String) {
            self.execution = execution
            self.filePath = filePath
            self.name = name
            self.schedule = schedule
        }
    }
}
