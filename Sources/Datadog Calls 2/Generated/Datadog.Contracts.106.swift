public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config.Types {
    public struct OrgSettings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config.Types {
    public var orgSettings: Datadog.Path.V2.Incidents.Config.Types.OrgSettings { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Types.OrgSettings {
    public func list(pageSize: Int64? = nil, pageOffset: Int64? = nil, includeDeleted: Bool? = nil, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentOrgSettingsListResponse {
        try await self.contract.v2.incidents.config.types.orgSettings.list(
            DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.ListQuery(pageSize: pageSize, pageOffset: pageOffset, includeDeleted: includeDeleted, include: include)
        )
    }
}
