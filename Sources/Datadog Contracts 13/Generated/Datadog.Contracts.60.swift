public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Wif {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terraform: Terraform.Interface, Sendable {
        public protocol Interface {
            var personaMapping: DatadogContracts13.V2.Wif.Terraform.PersonaMapping { get }
        }
    }
}

extension DatadogContracts13.V2.Wif.Terraform: HTTP.Interface {}
