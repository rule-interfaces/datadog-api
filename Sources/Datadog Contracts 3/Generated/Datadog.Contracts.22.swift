public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiImpact: AiImpact.Interface, Sendable {
        public protocol Interface {
            var userActivity: DatadogContracts3.V2.AiImpact.UserActivity { get }
        }
    }
}

extension DatadogContracts3.V2.AiImpact: HTTP.Interface {}
