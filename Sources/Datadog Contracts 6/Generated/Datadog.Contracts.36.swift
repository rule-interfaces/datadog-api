public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oci: Oci.Interface, Sendable {
        public protocol Interface {
            var products: DatadogContracts6.V2.Integration.Oci.Products { get }
            var tenancies: DatadogContracts6.V2.Integration.Oci.Tenancies { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Oci: HTTP.Interface {}
