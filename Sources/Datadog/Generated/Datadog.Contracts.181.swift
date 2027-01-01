public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_18
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct DegradationTemplate: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public func degradationTemplate(_ templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.DegradationTemplate {
        .init(contract: contract, pageId: pageId, templateId: templateId)
    }
}

extension Datadog.Path.V2.Page.DegradationTemplate {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.DegradationTemplate {
        try await self.contract.v2.statuspages.degradationTemplates.get(
            pageId: self.pageId,
            templateId: self.templateId,
            DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.GetQuery(include: include)
        )
    }

    public func update(include: String? = nil, data: Datadog.PatchDegradationTemplateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.DegradationTemplate {
        try await self.contract.v2.statuspages.degradationTemplates.update(
            pageId: self.pageId,
            templateId: self.templateId,
            DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.UpdateQuery(include: include),
            DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.degradationTemplates.delete(pageId: self.pageId, templateId: self.templateId) }
}
