public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts13.V2.LlmObs.V2.Experiments.Events { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Experiments: HTTP.Interface {}
