public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var principals: [String]
        public var productFilters: [Datadog.FiltersPerProduct]

        public init(name: String, principals: [String], productFilters: [Datadog.FiltersPerProduct]) {
            self.name = name
            self.principals = principals
            self.productFilters = productFilters
        }
    }
}
