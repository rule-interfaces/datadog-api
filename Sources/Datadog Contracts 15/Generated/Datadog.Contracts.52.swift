public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.OnCall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var onCall: DatadogContracts15.V2.OnCall.Teams.OnCall { get }
            var routingRules: DatadogContracts15.V2.OnCall.Teams.RoutingRules { get }
            func list() async throws(Datadog.Failure) -> Datadog.OnCallTeamsResponse
            func get(teamId: String) async throws(Datadog.Failure) -> Datadog.OnCallTeamResponse
        }
    }
}

extension DatadogContracts15.V2.OnCall.Teams: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/teams"
    }
}

extension DatadogContracts15.V2.OnCall.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/teams"
        \.teamId
    }
}
