public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts14.V2.Logs.Analytics.Aggregate { get }
        }
    }
}

extension DatadogContracts14.V2.Logs.Analytics: HTTP.Interface {}
