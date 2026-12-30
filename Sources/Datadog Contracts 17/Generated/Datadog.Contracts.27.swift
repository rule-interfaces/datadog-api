public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2.RemoteConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var asm: DatadogContracts17.V2.RemoteConfig.Products.Asm { get }
            var cws: DatadogContracts17.V2.RemoteConfig.Products.Cws { get }
            var rum: DatadogContracts17.V2.RemoteConfig.Products.Rum { get }
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products: HTTP.Interface {}
