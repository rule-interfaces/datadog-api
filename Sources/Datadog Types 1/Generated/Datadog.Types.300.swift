public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelAutomaticPricingRate: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var component: String
        public var currency: String
        public var mode: String
        public var unit: String
        public var contextMaxTokens: Int64?
        public var contextMinTokens: Int64?
        public var operation: String?
        public var serviceTier: String?

        public init(
            amount: String,
            component: String,
            currency: String,
            mode: String,
            unit: String,
            contextMaxTokens: Int64? = nil,
            contextMinTokens: Int64? = nil,
            operation: String? = nil,
            serviceTier: String? = nil
        ) {
            self.amount = amount
            self.component = component
            self.currency = currency
            self.mode = mode
            self.unit = unit
            self.contextMaxTokens = contextMaxTokens
            self.contextMinTokens = contextMinTokens
            self.operation = operation
            self.serviceTier = serviceTier
        }
    }
}
