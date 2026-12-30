public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Metrics {
    public struct ListTagIndexingRuleExemptions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var listTagIndexingRuleExemptions: Datadog.Path.V2.Metrics.ListTagIndexingRuleExemptions { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.ListTagIndexingRuleExemptions {
    public func list(
        filterMetricPrefix: String? = nil,
        filterSafe: Bool? = nil,
        filterTagIndexingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sort: String? = nil,
        pageSize: Int32? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionsResponse {
        try await self.contract.v2.metrics.listTagIndexingRuleExemptions.list(
            DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.Request.ListQuery(
                filterMetricPrefix: filterMetricPrefix,
                filterSafe: filterSafe,
                filterTagIndexingRuleId: filterTagIndexingRuleId,
                sort: sort,
                pageSize: pageSize,
                pageCursor: pageCursor
            )
        )
    }
}
