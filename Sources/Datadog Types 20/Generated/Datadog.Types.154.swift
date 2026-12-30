public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryCostUpsertRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var costsToAllocate: [Datadog.ArbitraryCostUpsertRequestDataAttributesCostsToAllocateItems]
        public var provider: [String]
        public var ruleName: String
        public var strategy: Datadog.ArbitraryCostUpsertRequestDataAttributesStrategy
        public var type: String
        public var enabled: Bool?
        public var orderId: Int64?
        public var rejected: Bool?

        public init(
            costsToAllocate: [Datadog.ArbitraryCostUpsertRequestDataAttributesCostsToAllocateItems],
            provider: [String],
            ruleName: String,
            strategy: Datadog.ArbitraryCostUpsertRequestDataAttributesStrategy,
            type: String,
            enabled: Bool? = nil,
            orderId: Int64? = nil,
            rejected: Bool? = nil
        ) {
            self.costsToAllocate = costsToAllocate
            self.provider = provider
            self.ruleName = ruleName
            self.strategy = strategy
            self.type = type
            self.enabled = enabled
            self.orderId = orderId
            self.rejected = rejected
        }
    }
}
