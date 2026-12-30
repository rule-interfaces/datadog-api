public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts13.V2.LlmObs.V3.Experiments.Events { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V3.Experiments: HTTP.Interface {}
