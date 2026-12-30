public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowInstanceCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowInstanceCreateResponseData?
        @Rest
        public var additional: [String: JSON]

        public init(data: Datadog.WorkflowInstanceCreateResponseData? = nil, additional: [String: JSON] = [:]) {
            self.data = data
            self.additional = additional
        }
    }
}
