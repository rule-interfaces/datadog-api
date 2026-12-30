public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.Scorecard {
    public struct Outcomes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard {
    public var outcomes: Datadog.Path.V2.Scorecard.Outcomes { .init(contract: contract) }
}

extension Datadog.Path.V2.Scorecard.Outcomes {
    public func list(
        pageSize: Int64? = nil,
        pageOffset: Int64? = nil,
        include: String? = nil,
        fieldsOutcome: String? = nil,
        fieldsRule: String? = nil,
        filterOutcomeServiceName: String? = nil,
        filterOutcomeState: String? = nil,
        filterRuleEnabled: Bool? = nil,
        filterRuleId: String? = nil,
        filterRuleName: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.OutcomesResponse {
        try await self.contract.v2.scorecard.outcomes.list(
            DatadogContracts18.V2.Scorecard.Outcomes.Request.ListQuery(
                pageSize: pageSize,
                pageOffset: pageOffset,
                include: include,
                fieldsOutcome: fieldsOutcome,
                fieldsRule: fieldsRule,
                filterOutcomeServiceName: filterOutcomeServiceName,
                filterOutcomeState: filterOutcomeState,
                filterRuleEnabled: filterRuleEnabled,
                filterRuleId: filterRuleId,
                filterRuleName: filterRuleName
            )
        )
    }

    public func create(data: Datadog.UpdateOutcomesAsyncRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.scorecard.outcomes.create(DatadogContracts18.V2.Scorecard.Outcomes.Request.Create(data: data))
    }
}
