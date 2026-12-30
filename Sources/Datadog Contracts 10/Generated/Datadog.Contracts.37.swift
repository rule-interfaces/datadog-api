public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ai: Ai.Interface, Sendable {
        public protocol Interface {
            var postmortem: DatadogContracts10.V2.Incidents.Ai.Postmortem { get }
        }
    }
}

extension DatadogContracts10.V2.Incidents.Ai: HTTP.Interface {}
