public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAnalytics: SecurityAnalytics.Interface, Sendable {
        public protocol Interface {
            var signals: DatadogContracts23.V1.SecurityAnalytics.Signals { get }
        }
    }
}

extension DatadogContracts23.V1.SecurityAnalytics: HTTP.Interface {}
