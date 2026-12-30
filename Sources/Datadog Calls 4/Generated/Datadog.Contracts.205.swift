public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations {
    public struct Count: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations {
    public var count: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations.Count { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigations.Count {
    public func get(
        field: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery.Field,
        filterTitle: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        filterVerdict: String? = nil,
        filterRuleId: String? = nil,
        filterRuleType: String? = nil,
        filterSignalSeverity: String? = nil,
        filterSignalSource: String? = nil,
        filterTags: String? = nil,
        filterEntity: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityAgentInvestigationCountsResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.count.get(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery(
                field: field,
                filterTitle: filterTitle,
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterVerdict: filterVerdict,
                filterRuleId: filterRuleId,
                filterRuleType: filterRuleType,
                filterSignalSeverity: filterSignalSeverity,
                filterSignalSource: filterSignalSource,
                filterTags: filterTags,
                filterEntity: filterEntity
            )
        )
    }
}
