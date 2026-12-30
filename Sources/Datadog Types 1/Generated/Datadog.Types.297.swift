public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelReferencePrice: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var component: String
        public var contextMinTokens: Int64
        public var currency: String
        public var mode: String
        public var unit: String
        public var contextMaxTokens: Int64?
        public var serviceTier: String?

        public init(amount: String, component: String, contextMinTokens: Int64, currency: String, mode: String, unit: String, contextMaxTokens: Int64? = nil, serviceTier: String? = nil) {
            self.amount = amount
            self.component = component
            self.contextMinTokens = contextMinTokens
            self.currency = currency
            self.mode = mode
            self.unit = unit
            self.contextMaxTokens = contextMaxTokens
            self.serviceTier = serviceTier
        }
    }
}
