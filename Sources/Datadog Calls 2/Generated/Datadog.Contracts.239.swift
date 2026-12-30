public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Servicenow {
    public struct Template: Sendable {
        package let contract: DatadogContracts.API
        package let templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public func template(_ templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Integration.Servicenow.Template { .init(contract: contract, templateId: templateId) }
}

extension Datadog.Path.V2.Integration.Servicenow.Template {
    public func get() async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse { try await self.contract.v2.integration.servicenow.handles.get(templateId: self.templateId) }

    public func replace(data: Datadog.ServiceNowTemplateUpdateRequestData) async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse {
        try await self.contract.v2.integration.servicenow.handles.replace(templateId: self.templateId, DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.servicenow.handles.delete(templateId: self.templateId) }
}
