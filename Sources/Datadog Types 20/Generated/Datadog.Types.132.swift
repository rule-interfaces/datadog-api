public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowListInstancesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WorkflowInstanceListItem]?
        public var meta: Datadog.WorkflowListInstancesResponseMeta?
        @Rest
        public var additional: [String: JSON]

        public init(data: [Datadog.WorkflowInstanceListItem]? = nil, meta: Datadog.WorkflowListInstancesResponseMeta? = nil, additional: [String: JSON] = [:]) {
            self.data = data
            self.meta = meta
            self.additional = additional
        }
    }
}
