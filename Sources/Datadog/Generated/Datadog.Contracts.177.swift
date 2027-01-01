public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_21
public import Datadog_Types_24
public import Datadog_Types_4
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Maintenance: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public func maintenance(_ maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.Maintenance { .init(contract: contract, pageId: pageId, maintenanceId: maintenanceId) }
}

extension Datadog.Path.V2.Page.Maintenance {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.Maintenance {
        try await self.contract.v2.statuspages.maintenances.get(
            pageId: self.pageId,
            maintenanceId: self.maintenanceId,
            DatadogContracts12.V2.Statuspages.Maintenances.Request.GetQuery(include: include)
        )
    }

    public func update(
        notifySubscribers: Bool? = nil,
        include: String? = nil,
        data: Datadog.PatchMaintenanceRequestData? = nil,
        meta: Datadog.MaintenanceRequestMeta? = nil
    ) async throws(Datadog.Failure) -> Datadog.Maintenance {
        try await self.contract.v2.statuspages.maintenances.update(
            pageId: self.pageId,
            maintenanceId: self.maintenanceId,
            DatadogContracts12.V2.Statuspages.Maintenances.Request.UpdateQuery(notifySubscribers: notifySubscribers, include: include),
            DatadogContracts12.V2.Statuspages.Maintenances.Request.Update(data: data, meta: meta)
        )
    }
}
