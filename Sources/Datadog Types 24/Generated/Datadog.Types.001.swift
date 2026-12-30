public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExecutionPolicyResponseData]
        public var meta: Datadog.ExecutionPolicyListResponseMeta

        public init(data: [Datadog.ExecutionPolicyResponseData], meta: Datadog.ExecutionPolicyListResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
