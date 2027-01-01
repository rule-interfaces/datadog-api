public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductCatalog: ProductCatalog.Interface, Sendable {
        public protocol Interface {
            var skus: DatadogContracts9.V2.ProductCatalog.Skus { get }
        }
    }
}

extension DatadogContracts9.V2.ProductCatalog: HTTP.Interface {}
