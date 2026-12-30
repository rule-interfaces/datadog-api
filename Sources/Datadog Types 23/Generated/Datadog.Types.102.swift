public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogSKUsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ProductCatalogSKUDataResponse]

        public init(data: [Datadog.ProductCatalogSKUDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrunedTraceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PrunedTraceData

        public init(data: Datadog.PrunedTraceData) {
            self.data = data
        }
    }
}
