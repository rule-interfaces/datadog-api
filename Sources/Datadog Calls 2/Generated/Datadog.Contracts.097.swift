public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct GoogleMeetConfigurations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var googleMeetConfigurations: Datadog.Path.V2.Incidents.Config.GoogleMeetConfigurations { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.GoogleMeetConfigurations {
    public func create(data: Datadog.IncidentGoogleMeetConfigurationDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentGoogleMeetConfigurationResponse {
        try await self.contract.v2.incidents.config.googleMeetConfigurations.create(DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Create(data: data))
    }
}
