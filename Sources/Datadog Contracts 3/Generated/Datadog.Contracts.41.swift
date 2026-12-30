public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.SecurityMonitoring.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var assignee: DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Assignee { get }
            var state: DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.State { get }
            var update: DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Update { get }
        }
    }
}

extension DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk: HTTP.Interface {}
