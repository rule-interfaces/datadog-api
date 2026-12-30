public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var inbound: String
        public var tiers: [Datadog.AiGatewayPolicyTierRequest]
        public var priority: Int64?

        public init(inbound: String, tiers: [Datadog.AiGatewayPolicyTierRequest], priority: Int64? = nil) {
            self.inbound = inbound
            self.tiers = tiers
            self.priority = priority
        }
    }
}
