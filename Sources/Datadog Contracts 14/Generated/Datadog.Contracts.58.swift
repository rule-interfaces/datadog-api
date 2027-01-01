public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAnalytics: SecurityAnalytics.Interface, Sendable {
        public protocol Interface {
            var signals: DatadogContracts14.V1.SecurityAnalytics.Signals { get }
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics: HTTP.Interface {}
