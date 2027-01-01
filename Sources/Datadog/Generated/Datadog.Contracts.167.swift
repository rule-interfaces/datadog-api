public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Maintenances {
    public struct Backfill: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Maintenances {
    public var backfill: Datadog.Path.V2.Page.Maintenances.Backfill { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.Maintenances.Backfill {
    public func callAsFunction(include: String? = nil, data: Datadog.CreateBackfilledMaintenanceRequestData? = nil) async throws(Datadog.Failure) -> Datadog.Maintenance {
        try await self.contract.v2.statuspages.maintenances.backfill(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunctionQuery(include: include),
            DatadogContracts12.V2.Statuspages.Maintenances.Backfill.RequestValues.CallAsFunction(data: data)
        )
    }
}
