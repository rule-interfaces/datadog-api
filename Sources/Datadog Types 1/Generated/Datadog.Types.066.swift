public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var costMultiplier: Double?
        public var name: String?
        public var zdrEligible: Bool?

        public init(costMultiplier: Double? = nil, name: String? = nil, zdrEligible: Bool? = nil) {
            self.costMultiplier = costMultiplier
            self.name = name
            self.zdrEligible = zdrEligible
        }
    }
}
