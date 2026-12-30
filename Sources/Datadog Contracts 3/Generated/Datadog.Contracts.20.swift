public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGuard: AiGuard.Interface, Sendable {
        public protocol Interface {
            var evaluate: DatadogContracts3.V2.AiGuard.Evaluate { get }
        }
    }
}

extension DatadogContracts3.V2.AiGuard: HTTP.Interface {}
