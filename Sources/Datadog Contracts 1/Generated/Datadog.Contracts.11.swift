public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agenthealth: Agenthealth.Interface, Sendable {
        public protocol Interface {
            var hosts: DatadogContracts1.V2.Agenthealth.Hosts { get }
            var issues: DatadogContracts1.V2.Agenthealth.Issues { get }
        }
    }
}

extension DatadogContracts1.V2.Agenthealth: HTTP.Interface {}
