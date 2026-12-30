public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var rules: Datadog.Path.V2.Incidents.Config.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.Rules {
    public func list(
        filterTaskId: String? = nil,
        filterTrigger: String? = nil,
        incidentTypeUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentRulesResponse {
        try await self.contract.v2.incidents.config.rules.list(
            DatadogContracts10.V2.Incidents.Config.Rules.Request.ListQuery(filterTaskId: filterTaskId, filterTrigger: filterTrigger, incidentTypeUuid: incidentTypeUuid)
        )
    }

    public func create(data: Datadog.IncidentRuleDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentRuleResponse {
        try await self.contract.v2.incidents.config.rules.create(DatadogContracts10.V2.Incidents.Config.Rules.Request.Create(data: data))
    }
}
