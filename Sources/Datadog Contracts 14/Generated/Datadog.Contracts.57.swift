public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.SecurityAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signals: Signals.Interface, Sendable {
        public protocol Interface {
            var addToIncident: DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident { get }
            var assignee: DatadogContracts14.V1.SecurityAnalytics.Signals.Assignee { get }
            var state: DatadogContracts14.V1.SecurityAnalytics.Signals.State { get }
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals: HTTP.Interface {}
