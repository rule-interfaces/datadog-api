public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2.RemoteConfig.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rum: Rum.Interface, Sendable {
        public protocol Interface {
            var configs: DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs { get }
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum: HTTP.Interface {}
