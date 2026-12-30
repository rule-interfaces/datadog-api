public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct Statuses: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var statuses: Datadog.Path.V2.Incidents.Config.Statuses { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Statuses {
    public func list(
        filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterEnabled: Bool? = nil,
        filterWithArchived: Bool? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentStatusesResponse {
        try await self.contract.v2.incidents.config.statuses.list(
            DatadogContracts10.V2.Incidents.Config.Statuses.Request.ListQuery(
                filterIncidentType: filterIncidentType,
                filterEnabled: filterEnabled,
                filterWithArchived: filterWithArchived,
                include: include
            )
        )
    }

    public func create(data: Datadog.IncidentStatusDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse {
        try await self.contract.v2.incidents.config.statuses.create(
            DatadogContracts10.V2.Incidents.Config.Statuses.Request.CreateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.Statuses.Request.Create(data: data)
        )
    }
}
