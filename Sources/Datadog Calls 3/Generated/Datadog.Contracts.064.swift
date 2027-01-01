public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23

extension Datadog.Path.V2.Scorecard {
    public struct Aggregation: Sendable {
        package let contract: DatadogContracts.API
        package let aggregation: String
    }
}

extension Datadog.Path.V2.Scorecard {
    public func aggregation(_ aggregation: String) -> Datadog.Path.V2.Scorecard.Aggregation { .init(contract: contract, aggregation: aggregation) }
}

extension Datadog.Path.V2.Scorecard.Aggregation {
    public func get(
        filterRuleId: String? = nil,
        filterRuleName: String? = nil,
        filterRuleLevel: String? = nil,
        filterRuleScorecardId: String? = nil,
        filterRuleIsCustom: Bool? = nil,
        filterRuleIsEnabled: Bool? = nil,
        sort: String? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListScorecardScoresResponse {
        try await self.contract.v2.scorecard.scores.get(
            aggregation: self.aggregation,
            DatadogContracts10.V2.Scorecard.Scores.Request.GetQuery(
                filterRuleId: filterRuleId,
                filterRuleName: filterRuleName,
                filterRuleLevel: filterRuleLevel,
                filterRuleScorecardId: filterRuleScorecardId,
                filterRuleIsCustom: filterRuleIsCustom,
                filterRuleIsEnabled: filterRuleIsEnabled,
                sort: sort,
                pageOffset: pageOffset,
                pageLimit: pageLimit
            )
        )
    }
}
