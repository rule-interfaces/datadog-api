public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18
public import Datadog_Types_23

extension Datadog.Path.V2.Monitor {
    public struct TemplateStep: Sendable {
        package let contract: DatadogContracts.API
        package let templateId: String
    }
}

extension Datadog.Path.V2.Monitor {
    public func template(_ templateId: String) -> Datadog.Path.V2.Monitor.TemplateStep { .init(contract: contract, templateId: templateId) }
}

extension Datadog.Path.V2.Monitor.TemplateStep {
    public func get(withAllVersions: Bool? = nil) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateResponse {
        try await self.contract.v2.monitor.template.get(templateId: self.templateId, DatadogContracts15.V2.Monitor.Template.Request.GetQuery(withAllVersions: withAllVersions))
    }

    public func replace(data: Datadog.MonitorUserTemplateUpdateData) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateResponse {
        try await self.contract.v2.monitor.template.replace(templateId: self.templateId, DatadogContracts15.V2.Monitor.Template.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.monitor.template.delete(templateId: self.templateId) }

    public func validate(data: Datadog.MonitorUserTemplateUpdateData) async throws(Datadog.Failure) {
        try await self.contract.v2.monitor.template.validateTemplateId(templateId: self.templateId, DatadogContracts15.V2.Monitor.Template.Request.ValidateTemplateId(data: data))
    }
}
