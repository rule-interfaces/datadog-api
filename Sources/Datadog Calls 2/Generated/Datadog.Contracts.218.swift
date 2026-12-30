public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct ChannelStep: Sendable {
        package let contract: DatadogContracts.API
        package let tenantName: String
        package let teamName: String
        package let channelName: String
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public func channel(_ tenantName: String, _ teamName: String, _ channelName: String) -> Datadog.Path.V2.Integration.MsTeams.Configuration.ChannelStep {
        .init(contract: contract, tenantName: tenantName, teamName: teamName, channelName: channelName)
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.ChannelStep {
    public func get() async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsGetChannelByNameResponse {
        try await self.contract.v2.integration.msTeams.configuration.channel.get(tenantName: self.tenantName, teamName: self.teamName, channelName: self.channelName)
    }
}
