public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.MsTeams.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channel: Channel.Interface, Sendable {
        public protocol Interface {
            func get(tenantName: String, teamName: String, channelName: String) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsGetChannelByNameResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.Channel: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.Channel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/ms-teams/configuration/channel"
        \.tenantName
        \.teamName
        \.channelName
    }
}
