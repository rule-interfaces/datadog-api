public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Metrics {
    public struct TagIndexingRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var tagIndexingRules: Datadog.Path.V2.Metrics.TagIndexingRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.TagIndexingRules {
    public func list(pageLimit: Int64? = nil, pageOffset: Int64? = nil, search: String? = nil) async throws(Datadog.Failure) -> Datadog.TagIndexingRulesResponse {
        try await self.contract.v2.metrics.tagIndexingRules.list(DatadogContracts14.V2.Metrics.TagIndexingRules.Request.ListQuery(pageLimit: pageLimit, pageOffset: pageOffset, search: search))
    }

    public func create(data: Datadog.TagIndexingRuleCreateData) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse {
        try await self.contract.v2.metrics.tagIndexingRules.create(DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Create(data: data))
    }
}
