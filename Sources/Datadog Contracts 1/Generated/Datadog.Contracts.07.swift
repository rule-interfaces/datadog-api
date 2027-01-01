public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var appKeyRegistrations: DatadogContracts1.V2.Actions.AppKeyRegistrations { get }
            var connections: DatadogContracts1.V2.Actions.Connections { get }
            var executionPolicies: DatadogContracts1.V2.Actions.ExecutionPolicies { get }
        }
    }
}

extension DatadogContracts1.V2.Actions: HTTP.Interface {}
