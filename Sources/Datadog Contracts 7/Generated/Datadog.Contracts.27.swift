public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spans: Spans.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts7.V2.LlmObs.V1.Spans.Events { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V1.Spans: HTTP.Interface {}
