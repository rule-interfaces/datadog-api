public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spans: Spans.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts19.V2.Spans.Analytics { get }
            var events: DatadogContracts19.V2.Spans.Events { get }
        }
    }
}

extension DatadogContracts19.V2.Spans: HTTP.Interface {}
