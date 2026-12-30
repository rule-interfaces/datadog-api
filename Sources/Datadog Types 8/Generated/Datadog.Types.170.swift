public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyProductsDataAttributesProductsItems: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var productKey: String?

        public init(enabled: Bool? = nil, productKey: String? = nil) {
            self.enabled = enabled
            self.productKey = productKey
        }
    }
}
