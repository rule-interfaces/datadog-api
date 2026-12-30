public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MetricMetadataOrigin: Hashable, Sendable, JSON.Coded {
        public var product: String?
        public var productDetail: String?
        public var subProduct: String?

        public init(product: String? = nil, productDetail: String? = nil, subProduct: String? = nil) {
            self.product = product
            self.productDetail = productDetail
            self.subProduct = subProduct
        }
    }
}
