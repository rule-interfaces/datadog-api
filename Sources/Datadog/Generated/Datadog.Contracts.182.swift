public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct MaintenanceTemplate: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public func maintenanceTemplate(_ templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.MaintenanceTemplate {
        .init(contract: contract, pageId: pageId, templateId: templateId)
    }
}

extension Datadog.Path.V2.Page.MaintenanceTemplate {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate {
        try await self.contract.v2.statuspages.maintenanceTemplates.get(
            pageId: self.pageId,
            templateId: self.templateId,
            DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.GetQuery(include: include)
        )
    }

    public func update(include: String? = nil, data: Datadog.PatchMaintenanceTemplateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate {
        try await self.contract.v2.statuspages.maintenanceTemplates.update(
            pageId: self.pageId,
            templateId: self.templateId,
            DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.UpdateQuery(include: include),
            DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.maintenanceTemplates.delete(pageId: self.pageId, templateId: self.templateId) }
}
