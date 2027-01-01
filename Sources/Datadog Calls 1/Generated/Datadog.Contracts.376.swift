public import Datadog_Contracts_4
public import Datadog_Types_15
public import Datadog_Types_24

extension Datadog.Path.V2.Governance {
    public struct TagRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var tagRules: Datadog.Path.V2.Governance.TagRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.TagRules {
    public func list(
        includeDisabled: Bool? = nil,
        includeDeleted: Bool? = nil,
        include: String? = nil,
        filterSource: DatadogContracts4.V2.Governance.TagRules.Request.ListQuery.FilterSource? = nil,
        tsStart: Int64? = nil,
        tsEnd: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.TagRulesListResponse {
        try await self.contract.v2.governance.tagRules.list(
            DatadogContracts4.V2.Governance.TagRules.Request.ListQuery(
                includeDisabled: includeDisabled,
                includeDeleted: includeDeleted,
                include: include,
                filterSource: filterSource,
                tsStart: tsStart,
                tsEnd: tsEnd
            )
        )
    }

    public func create(data: Datadog.TagRuleCreateData) async throws(Datadog.Failure) -> Datadog.TagRuleResponse {
        try await self.contract.v2.governance.tagRules.create(DatadogContracts4.V2.Governance.TagRules.Request.Create(data: data))
    }
}
