public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.RemoteConfig.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asm: Asm.Interface, Sendable {
        public protocol Interface {
            var waf: DatadogContracts9.V2.RemoteConfig.Products.Asm.Waf { get }
        }
    }
}

extension DatadogContracts9.V2.RemoteConfig.Products.Asm: HTTP.Interface {}
