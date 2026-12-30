public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluators: Evaluators.Interface, Sendable {
        public protocol Interface {
            var custom: DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators: HTTP.Interface {}
