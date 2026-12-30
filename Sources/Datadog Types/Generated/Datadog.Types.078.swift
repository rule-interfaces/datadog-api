public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowData

        public init(data: Datadog.WorkflowData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowData?

        public init(data: Datadog.WorkflowData? = nil) {
            self.data = data
        }
    }
}
