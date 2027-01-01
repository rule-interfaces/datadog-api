public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnCall: OnCall.Interface, Sendable {
        public protocol Interface {
            var escalationPolicies: DatadogContracts8.V2.OnCall.EscalationPolicies { get }
            var pages: DatadogContracts8.V2.OnCall.Pages { get }
            var schedules: DatadogContracts8.V2.OnCall.Schedules { get }
            var teams: DatadogContracts8.V2.OnCall.Teams { get }
            var users: DatadogContracts8.V2.OnCall.Users { get }
        }
    }
}

extension DatadogContracts8.V2.OnCall: HTTP.Interface {}
