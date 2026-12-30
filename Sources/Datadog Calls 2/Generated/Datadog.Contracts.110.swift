public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct GoogleMeetConfiguration: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func googleMeetConfiguration(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.GoogleMeetConfiguration { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Incidents.Config.GoogleMeetConfiguration {
    public func update(data: Datadog.IncidentGoogleMeetConfigurationPatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentGoogleMeetConfigurationResponse {
        try await self.contract.v2.incidents.config.googleMeetConfigurations.update(id: self.id, DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Update(data: data))
    }
}
