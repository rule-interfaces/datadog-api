public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkflowsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WorkflowListItem]?
        public var meta: Datadog.ListWorkflowsResponseMeta?

        public init(data: [Datadog.WorkflowListItem]? = nil, meta: Datadog.ListWorkflowsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
