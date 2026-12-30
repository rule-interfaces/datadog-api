public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_10
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct MaintenanceTemplates: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var maintenanceTemplates: Datadog.Path.V2.Page.MaintenanceTemplates { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.MaintenanceTemplates {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplateArray {
        try await self.contract.v2.statuspages.maintenanceTemplates.list(pageId: self.pageId, DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Request.ListQuery(include: include))
    }

    public func create(include: String? = nil, data: Datadog.CreateMaintenanceTemplateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate {
        try await self.contract.v2.statuspages.maintenanceTemplates.create(
            pageId: self.pageId,
            DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Request.CreateQuery(include: include),
            DatadogContracts20.V2.Statuspages.MaintenanceTemplates.Request.Create(data: data)
        )
    }
}
