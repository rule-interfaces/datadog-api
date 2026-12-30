public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExecutionPolicyResponseData

        public init(data: Datadog.ExecutionPolicyResponseData) {
            self.data = data
        }
    }
}
