import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileLineItem: Hashable, Sendable, JSON.Coded {
        @Named("BilledCost")
        public var billedCost: Double?
        @Named("BillingCurrency")
        public var billingCurrency: String?
        @Named("ChargeDescription")
        public var chargeDescription: String?
        @Named("ChargePeriodEnd")
        public var chargePeriodEnd: String?
        @Named("ChargePeriodStart")
        public var chargePeriodStart: String?
        @Named("ProviderName")
        public var providerName: String?
        @Named("Tags")
        public var tags: [String: String]?

        public init(
            billedCost: Double? = nil,
            billingCurrency: String? = nil,
            chargeDescription: String? = nil,
            chargePeriodEnd: String? = nil,
            chargePeriodStart: String? = nil,
            providerName: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.billedCost = billedCost
            self.billingCurrency = billingCurrency
            self.chargeDescription = chargeDescription
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.providerName = providerName
            self.tags = tags
        }
    }
}
