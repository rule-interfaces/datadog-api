public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkflowsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ListWorkflowsResponseMetaPage?

        public init(page: Datadog.ListWorkflowsResponseMetaPage? = nil) {
            self.page = page
        }
    }
}
