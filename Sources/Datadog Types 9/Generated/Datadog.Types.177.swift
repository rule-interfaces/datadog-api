public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyTierRequest: Hashable, Sendable, JSON.Coded {
        public var targets: [Datadog.AiGatewayPolicyTargetRequest]
        public var priority: Int64?

        public init(targets: [Datadog.AiGatewayPolicyTargetRequest], priority: Int64? = nil) {
            self.targets = targets
            self.priority = priority
        }
    }
}
