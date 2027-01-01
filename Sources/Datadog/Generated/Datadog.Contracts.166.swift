public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_24
public import Datadog_Types_4
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Maintenances: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var maintenances: Datadog.Path.V2.Page.Maintenances { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.Maintenances {
    public func create(
        notifySubscribers: Bool? = nil,
        include: String? = nil,
        data: Datadog.CreateMaintenanceRequestData? = nil,
        meta: Datadog.MaintenanceRequestMeta? = nil
    ) async throws(Datadog.Failure) -> Datadog.Maintenance {
        try await self.contract.v2.statuspages.maintenances.create(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.Maintenances.Request.CreateQuery(notifySubscribers: notifySubscribers, include: include),
            DatadogContracts12.V2.Statuspages.Maintenances.Request.Create(data: data, meta: meta)
        )
    }
}
