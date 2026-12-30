public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceCapacityOverrideAttributes: Hashable, Sendable, JSON.Coded {
        public var capacityMicrocents: Int64
        public var instanceKey: String
        public var reason: String?

        public init(capacityMicrocents: Int64, instanceKey: String, reason: String? = nil) {
            self.capacityMicrocents = capacityMicrocents
            self.instanceKey = instanceKey
            self.reason = reason
        }
    }
}
