public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Incidents.Config.Global {
    public struct Settings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config.Global {
    public var settings: Datadog.Path.V2.Incidents.Config.Global.Settings { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Global.Settings {
    public func get() async throws(Datadog.Failure) -> Datadog.GlobalIncidentSettingsResponse { try await self.contract.v2.incidents.config.global.settings.get() }

    public func update(data: Datadog.GlobalIncidentSettingsDataRequest) async throws(Datadog.Failure) -> Datadog.GlobalIncidentSettingsResponse {
        try await self.contract.v2.incidents.config.global.settings.update(DatadogContracts10.V2.Incidents.Config.Global.Settings.Request.Update(data: data))
    }
}
