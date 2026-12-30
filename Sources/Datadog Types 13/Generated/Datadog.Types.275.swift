public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookTemplateVariableAvailableValuesQueryLogRumSpans: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var groupBy: [Datadog.NotebookTemplateVariableAvailableValuesQueryGroupBy]
        public var search: Datadog.NotebookTemplateVariableAvailableValuesQuerySearch

        public init(dataSource: String, groupBy: [Datadog.NotebookTemplateVariableAvailableValuesQueryGroupBy], search: Datadog.NotebookTemplateVariableAvailableValuesQuerySearch) {
            self.dataSource = dataSource
            self.groupBy = groupBy
            self.search = search
        }
    }
}
