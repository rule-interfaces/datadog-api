public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Maintenance {
    public struct Update: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Maintenance {
    public func update(_ updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.Maintenance.Update {
        .init(contract: contract, pageId: pageId, maintenanceId: maintenanceId, updateId: updateId)
    }
}

extension Datadog.Path.V2.Page.Maintenance.Update {
    public func update(data: Datadog.PatchMaintenanceUpdateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.MaintenanceUpdate {
        try await self.contract.v2.statuspages.maintenances.updates.update(
            pageId: self.pageId,
            maintenanceId: self.maintenanceId,
            updateId: self.updateId,
            DatadogContracts12.V2.Statuspages.Maintenances.Updates.Request.Update(data: data)
        )
    }
}
