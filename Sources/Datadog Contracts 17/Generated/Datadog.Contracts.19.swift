public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts17.V2.RemoteConfig.Products.Asm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waf: Waf.Interface, Sendable {
        public protocol Interface {
            var customRules: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules { get }
            var exclusionFilters: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters { get }
            var policies: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies { get }
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf: HTTP.Interface {}
