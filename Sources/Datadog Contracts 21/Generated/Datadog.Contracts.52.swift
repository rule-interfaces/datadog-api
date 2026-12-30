public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wif: Wif.Interface, Sendable {
        public protocol Interface {
            var aws: DatadogContracts21.V2.Wif.Aws { get }
            var github: DatadogContracts21.V2.Wif.Github { get }
            var oidc: DatadogContracts21.V2.Wif.Oidc { get }
            var terraform: DatadogContracts21.V2.Wif.Terraform { get }
        }
    }
}

extension DatadogContracts21.V2.Wif: HTTP.Interface {}
