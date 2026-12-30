public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config.IncidentType {
    public struct OrgSettings: Sendable {
        package let contract: DatadogContracts.API
        package let incidentTypeId: String
    }
}

extension Datadog.Path.V2.Incidents.Config.IncidentType {
    public var orgSettings: Datadog.Path.V2.Incidents.Config.IncidentType.OrgSettings { .init(contract: contract, incidentTypeId: incidentTypeId) }
}

extension Datadog.Path.V2.Incidents.Config.IncidentType.OrgSettings {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentOrgSettingsResponse {
        try await self.contract.v2.incidents.config.types.orgSettings.get(
            incidentTypeId: self.incidentTypeId,
            DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.GetQuery(include: include)
        )
    }
}
