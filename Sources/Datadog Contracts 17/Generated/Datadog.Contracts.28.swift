public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RemoteConfig: RemoteConfig.Interface, Sendable {
        public protocol Interface {
            var products: DatadogContracts17.V2.RemoteConfig.Products { get }
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig: HTTP.Interface {}
