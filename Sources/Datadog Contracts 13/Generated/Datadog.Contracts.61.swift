public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wif: Wif.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts13.V2.Wif.Aws { get }
            var github: DatadogContracts13.V2.Wif.Github { get }
            var oidc: DatadogContracts13.V2.Wif.Oidc { get }
            var terraform: DatadogContracts13.V2.Wif.Terraform { get }
        }
    }
}

extension DatadogContracts13.V2.Wif: HTTP.Interface {}
