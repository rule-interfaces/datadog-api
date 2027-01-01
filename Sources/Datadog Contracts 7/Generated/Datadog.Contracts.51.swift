public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var experiments: DatadogContracts7.V2.LlmObs.V2.Experiments { get }
            var datasets: DatadogContracts7.V2.LlmObs.V2.Datasets { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V2: HTTP.Interface {}
