public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct PostmortemTemplates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var postmortemTemplates: Datadog.Path.V2.Incidents.Config.PostmortemTemplates { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.PostmortemTemplates {
    public func list(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.PostmortemTemplatesResponse {
        try await self.contract.v2.incidents.config.postmortemTemplates.list(
            DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.ListQuery(filterIncidentType: filterIncidentType, sort: sort)
        )
    }

    public func create(data: Datadog.PostmortemTemplateDataRequest) async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse {
        try await self.contract.v2.incidents.config.postmortemTemplates.create(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Create(data: data))
    }
}
