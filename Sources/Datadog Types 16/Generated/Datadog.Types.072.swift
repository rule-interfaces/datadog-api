public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstanceListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayRateLimitInstanceResource]

        public init(data: [Datadog.AiGatewayRateLimitInstanceResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitUsageListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayRateLimitUsageResource]

        public init(data: [Datadog.AiGatewayRateLimitUsageResource]) {
            self.data = data
        }
    }
}
