public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2.Spans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts19.V2.Spans.Analytics.Aggregate { get }
        }
    }
}

extension DatadogContracts19.V2.Spans.Analytics: HTTP.Interface {}
