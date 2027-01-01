public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_20
public import IETF_RFC_3339

extension Datadog.Path.V2.Usage {
    public struct HistoricalCost: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var historicalCost: Datadog.Path.V2.Usage.HistoricalCost { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.HistoricalCost {
    public func list(
        startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        view: String? = nil,
        endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeConnectedAccounts: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse {
        try await self.contract.v2.usage.historicalCost.list(
            DatadogContracts13.V2.Usage.HistoricalCost.Request.ListQuery(startMonth: startMonth, view: view, endMonth: endMonth, includeConnectedAccounts: includeConnectedAccounts)
        )
    }
}
