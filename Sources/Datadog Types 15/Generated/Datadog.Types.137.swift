public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowListInstancesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.WorkflowListInstancesResponseMetaPage?
        @Rest
        public var additional: [String: JSON]

        public init(page: Datadog.WorkflowListInstancesResponseMetaPage? = nil, additional: [String: JSON] = [:]) {
            self.page = page
            self.additional = additional
        }
    }
}
