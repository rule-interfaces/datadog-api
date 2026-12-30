public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyAttributes: Hashable, Sendable, JSON.Coded {
        public var priority: Int64
        public var tiers: [Datadog.AiGatewayPolicyTier]

        public init(priority: Int64, tiers: [Datadog.AiGatewayPolicyTier]) {
            self.priority = priority
            self.tiers = tiers
        }
    }
}
