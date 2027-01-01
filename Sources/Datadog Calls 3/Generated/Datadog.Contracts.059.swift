public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_10
public import Datadog_Types_23

extension Datadog.Path.V2.Scorecard {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard {
    public var rules: Datadog.Path.V2.Scorecard.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.Scorecard.Rules {
    public func list(
        pageSize: Int64? = nil,
        pageOffset: Int64? = nil,
        include: String? = nil,
        filterRuleId: String? = nil,
        filterRuleEnabled: Bool? = nil,
        filterRuleCustom: Bool? = nil,
        filterRuleName: String? = nil,
        filterRuleDescription: String? = nil,
        fieldsRule: String? = nil,
        fieldsScorecard: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListRulesResponse {
        try await self.contract.v2.scorecard.rules.list(
            DatadogContracts10.V2.Scorecard.Rules.Request.ListQuery(
                pageSize: pageSize,
                pageOffset: pageOffset,
                include: include,
                filterRuleId: filterRuleId,
                filterRuleEnabled: filterRuleEnabled,
                filterRuleCustom: filterRuleCustom,
                filterRuleName: filterRuleName,
                filterRuleDescription: filterRuleDescription,
                fieldsRule: fieldsRule,
                fieldsScorecard: fieldsScorecard
            )
        )
    }

    public func create(data: Datadog.CreateRuleRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CreateRuleResponse {
        try await self.contract.v2.scorecard.rules.create(DatadogContracts10.V2.Scorecard.Rules.Request.Create(data: data))
    }
}
