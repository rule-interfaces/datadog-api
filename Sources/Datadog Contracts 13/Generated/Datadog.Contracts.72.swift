public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LlmObs: LlmObs.Interface, Sendable {
        public protocol Interface {
            var v1: DatadogContracts13.V2.LlmObs.V1 { get }
            var v2: DatadogContracts13.V2.LlmObs.V2 { get }
            var v3: DatadogContracts13.V2.LlmObs.V3 { get }
        }
    }
}

extension DatadogContracts13.V2.LlmObs: HTTP.Interface {}
