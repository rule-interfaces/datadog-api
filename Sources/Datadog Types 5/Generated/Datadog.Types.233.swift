public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookTemplateVariableAvailableValuesQueryMetrics: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var query: String

        public init(dataSource: String, query: String) {
            self.dataSource = dataSource
            self.query = query
        }
    }
}
