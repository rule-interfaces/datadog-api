public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRateLimitResource

        public init(data: Datadog.AiGatewayRateLimitResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ApplicationSecurityPolicyData]?

        public init(data: [Datadog.ApplicationSecurityPolicyData]? = nil) {
            self.data = data
        }
    }
}
