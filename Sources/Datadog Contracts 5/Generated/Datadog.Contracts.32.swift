public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var integrations: DatadogContracts5.V2.Incidents.Relationships.Integrations { get }
            var todos: DatadogContracts5.V2.Incidents.Relationships.Todos { get }
        }
    }
}

extension DatadogContracts5.V2.Incidents.Relationships: HTTP.Interface {}
