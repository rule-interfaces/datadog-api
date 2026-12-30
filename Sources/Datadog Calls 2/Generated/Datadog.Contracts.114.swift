public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct PostmortemTemplate: Sendable {
        package let contract: DatadogContracts.API
        package let templateId: String
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func postmortemTemplate(_ templateId: String) -> Datadog.Path.V2.Incidents.Config.PostmortemTemplate { .init(contract: contract, templateId: templateId) }
}

extension Datadog.Path.V2.Incidents.Config.PostmortemTemplate {
    public func get() async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse { try await self.contract.v2.incidents.config.postmortemTemplates.get(templateId: self.templateId) }

    public func update(data: Datadog.PostmortemTemplateDataRequest) async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse {
        try await self.contract.v2.incidents.config.postmortemTemplates.update(templateId: self.templateId, DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.postmortemTemplates.delete(templateId: self.templateId) }
}
