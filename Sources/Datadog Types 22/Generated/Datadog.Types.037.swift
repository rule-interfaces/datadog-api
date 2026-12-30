public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayPolicyResource]

        public init(data: [Datadog.AiGatewayPolicyResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayPolicyResource

        public init(data: Datadog.AiGatewayPolicyResource) {
            self.data = data
        }
    }
}
