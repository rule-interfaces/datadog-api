public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spans: Spans.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts13.V2.LlmObs.V1.Spans.Events { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Spans: HTTP.Interface {}
