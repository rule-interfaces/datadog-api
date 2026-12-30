public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
        package let statusId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func status(_ statusId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.Status { .init(contract: contract, statusId: statusId) }
}

extension Datadog.Path.V2.Incidents.Config.Status {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse {
        try await self.contract.v2.incidents.config.statuses.get(statusId: self.statusId, DatadogContracts10.V2.Incidents.Config.Statuses.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.IncidentStatusPatchDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse {
        try await self.contract.v2.incidents.config.statuses.update(
            statusId: self.statusId,
            DatadogContracts10.V2.Incidents.Config.Statuses.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.Statuses.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.statuses.delete(statusId: self.statusId) }
}
