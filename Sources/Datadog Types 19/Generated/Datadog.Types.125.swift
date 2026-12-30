public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyProductsData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TenancyProductsData.TypeValue
        public var attributes: Datadog.TenancyProductsDataAttributes?
        public var id: String?

        public init(attributes: Datadog.TenancyProductsDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .ociTenancyProduct
        }

        private init(type: Datadog.TenancyProductsData.TypeValue, attributes: Datadog.TenancyProductsDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TenancyProductsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TenancyProductsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ociTenancyProduct = "oci_tenancy_product"
    }
}
