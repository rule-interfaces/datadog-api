public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_24
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var summary: Datadog.Path.V1.Usage.Summary { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.Summary {
    public func get(
        startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeOrgDetails: Bool? = nil,
        includeConnectedAccounts: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.UsageSummaryResponse {
        try await self.contract.v1.usage.summary.get(
            DatadogContracts15.V1.Usage.Summary.Request.GetQuery(startMonth: startMonth, endMonth: endMonth, includeOrgDetails: includeOrgDetails, includeConnectedAccounts: includeConnectedAccounts)
        )
    }
}
