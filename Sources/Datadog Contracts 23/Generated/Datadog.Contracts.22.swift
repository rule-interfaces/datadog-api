public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1.SecurityAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signals: Signals.Interface, Sendable {
        public protocol Interface {
            var addToIncident: DatadogContracts23.V1.SecurityAnalytics.Signals.AddToIncident { get }
            var assignee: DatadogContracts23.V1.SecurityAnalytics.Signals.Assignee { get }
            var state: DatadogContracts23.V1.SecurityAnalytics.Signals.State { get }
        }
    }
}

extension DatadogContracts23.V1.SecurityAnalytics.Signals: HTTP.Interface {}
