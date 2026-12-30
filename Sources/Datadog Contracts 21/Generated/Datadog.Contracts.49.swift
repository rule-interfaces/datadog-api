public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts21.V2.Wif {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            var intakeMapping: DatadogContracts21.V2.Wif.Oidc.IntakeMapping { get }
            var personaMapping: DatadogContracts21.V2.Wif.Oidc.PersonaMapping { get }
            var provider: DatadogContracts21.V2.Wif.Oidc.Provider { get }
        }
    }
}

extension DatadogContracts21.V2.Wif.Oidc: HTTP.Interface {}
