public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var events: DatadogContracts7.V2.LlmObs.V3.Experiments.Events { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V3.Experiments: HTTP.Interface {}
