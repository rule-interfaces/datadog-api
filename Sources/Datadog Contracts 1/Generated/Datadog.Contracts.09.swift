public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Agenthealth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            var issues: DatadogContracts1.V2.Agenthealth.Hosts.Issues { get }
        }
    }
}

extension DatadogContracts1.V2.Agenthealth.Hosts: HTTP.Interface {}
