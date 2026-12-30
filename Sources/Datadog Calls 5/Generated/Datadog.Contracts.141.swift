public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_20
public import IETF_RFC_3339

extension Datadog.Path.V2.Usage {
    public struct EstimatedCost: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var estimatedCost: Datadog.Path.V2.Usage.EstimatedCost { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.EstimatedCost {
    public func list(
        view: String? = nil,
        startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        costAggregation: String? = nil,
        includeConnectedAccounts: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse {
        try await self.contract.v2.usage.estimatedCost.list(
            DatadogContracts21.V2.Usage.EstimatedCost.Request.ListQuery(
                view: view,
                startMonth: startMonth,
                endMonth: endMonth,
                startDate: startDate,
                endDate: endDate,
                costAggregation: costAggregation,
                includeConnectedAccounts: includeConnectedAccounts
            )
        )
    }
}
