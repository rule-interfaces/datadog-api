public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_22
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct BillableSummary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var billableSummary: Datadog.Path.V1.Usage.BillableSummary { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.BillableSummary {
    public func get(month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, includeConnectedAccounts: Bool? = nil) async throws(Datadog.Failure) -> Datadog.UsageBillableSummaryResponse {
        try await self.contract.v1.usage.billableSummary.get(DatadogContracts15.V1.Usage.BillableSummary.Request.GetQuery(month: month, includeConnectedAccounts: includeConnectedAccounts))
    }
}
