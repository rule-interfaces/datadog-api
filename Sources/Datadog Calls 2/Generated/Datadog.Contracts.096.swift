public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct GoogleChatConfigurations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var googleChatConfigurations: Datadog.Path.V2.Incidents.Config.GoogleChatConfigurations { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.GoogleChatConfigurations {
    public func create(data: Datadog.IncidentGoogleChatConfigurationDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentGoogleChatConfigurationResponse {
        try await self.contract.v2.incidents.config.googleChatConfigurations.create(DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Create(data: data))
    }
}
