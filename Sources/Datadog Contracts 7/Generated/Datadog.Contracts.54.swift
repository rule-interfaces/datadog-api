public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var experiments: DatadogContracts7.V2.LlmObs.V3.Experiments { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V3: HTTP.Interface {}
