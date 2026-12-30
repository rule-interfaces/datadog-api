public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyProductsDataAttributes: Hashable, Sendable, JSON.Coded {
        public var products: [Datadog.TenancyProductsDataAttributesProductsItems]?

        public init(products: [Datadog.TenancyProductsDataAttributesProductsItems]? = nil) {
            self.products = products
        }
    }
}
