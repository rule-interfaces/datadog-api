public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var appKeyRegistrations: DatadogContracts3.V2.Actions.AppKeyRegistrations { get }
            var connections: DatadogContracts3.V2.Actions.Connections { get }
            var executionPolicies: DatadogContracts3.V2.Actions.ExecutionPolicies { get }
        }
    }
}

extension DatadogContracts3.V2.Actions: HTTP.Interface {}
