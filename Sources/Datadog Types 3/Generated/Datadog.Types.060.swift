public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FiltersPerProduct: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public var product: String

        public init(filters: [String], product: String) {
            self.filters = filters
            self.product = product
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineFilter: Hashable, Sendable, JSON.Coded {
        public var query: String?

        public init(query: String? = nil) {
            self.query = query
        }
    }
}
