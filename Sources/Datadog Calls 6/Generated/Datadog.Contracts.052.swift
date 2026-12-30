public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_16
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct DegradationTemplates: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var degradationTemplates: Datadog.Path.V2.Page.DegradationTemplates { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.DegradationTemplates {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.DegradationTemplateArray {
        try await self.contract.v2.statuspages.degradationTemplates.list(pageId: self.pageId, DatadogContracts20.V2.Statuspages.DegradationTemplates.Request.ListQuery(include: include))
    }

    public func create(include: String? = nil, data: Datadog.CreateDegradationTemplateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.DegradationTemplate {
        try await self.contract.v2.statuspages.degradationTemplates.create(
            pageId: self.pageId,
            DatadogContracts20.V2.Statuspages.DegradationTemplates.Request.CreateQuery(include: include),
            DatadogContracts20.V2.Statuspages.DegradationTemplates.Request.Create(data: data)
        )
    }
}
