public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct GoogleChatConfiguration: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func googleChatConfiguration(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.GoogleChatConfiguration { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Incidents.Config.GoogleChatConfiguration {
    public func update(data: Datadog.IncidentGoogleChatConfigurationPatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentGoogleChatConfigurationResponse {
        try await self.contract.v2.incidents.config.googleChatConfigurations.update(id: self.id, DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Update(data: data))
    }
}
