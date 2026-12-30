public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostRecommendationDataAttributesPotentialDailySavings: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        public var currency: String?

        public init(amount: Double? = nil, currency: String? = nil) {
            self.amount = amount
            self.currency = currency
        }
    }
}
