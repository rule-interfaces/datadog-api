public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargebackBreakdown: Hashable, Sendable, JSON.Coded {
        public var chargeType: String?
        public var cost: Double?
        public var productName: String?

        public init(chargeType: String? = nil, cost: Double? = nil, productName: String? = nil) {
            self.chargeType = chargeType
            self.cost = cost
            self.productName = productName
        }
    }
}
