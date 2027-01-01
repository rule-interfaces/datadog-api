public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Wif {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            var intakeMapping: DatadogContracts13.V2.Wif.Aws.IntakeMapping { get }
            var personaMapping: DatadogContracts13.V2.Wif.Aws.PersonaMapping { get }
        }
    }
}

extension DatadogContracts13.V2.Wif.Aws: HTTP.Interface {}
