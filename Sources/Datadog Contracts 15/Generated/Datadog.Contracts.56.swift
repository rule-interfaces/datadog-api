public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnCall: OnCall.Interface, Sendable {
        public protocol Interface {
            var escalationPolicies: DatadogContracts15.V2.OnCall.EscalationPolicies { get }
            var pages: DatadogContracts15.V2.OnCall.Pages { get }
            var schedules: DatadogContracts15.V2.OnCall.Schedules { get }
            var teams: DatadogContracts15.V2.OnCall.Teams { get }
            var users: DatadogContracts15.V2.OnCall.Users { get }
        }
    }
}

extension DatadogContracts15.V2.OnCall: HTTP.Interface {}
