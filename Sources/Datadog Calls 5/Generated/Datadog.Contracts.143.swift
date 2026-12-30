public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_21
public import IETF_RFC_3339

extension Datadog.Path.V2.Usage {
    public struct HourlyUsage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var hourlyUsage: Datadog.Path.V2.Usage.HourlyUsage { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.HourlyUsage {
    public func list(
        filterTimestampStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        filterProductFamilies: String,
        filterTimestampEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterIncludeDescendants: Bool? = nil,
        filterIncludeConnectedAccounts: Bool? = nil,
        filterIncludeBreakdown: Bool? = nil,
        filterVersions: String? = nil,
        pageLimit: Int32? = nil,
        pageNextRecordId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.HourlyUsageResponse {
        try await self.contract.v2.usage.hourlyUsage.list(
            DatadogContracts21.V2.Usage.HourlyUsage.Request.ListQuery(
                filterTimestampStart: filterTimestampStart,
                filterProductFamilies: filterProductFamilies,
                filterTimestampEnd: filterTimestampEnd,
                filterIncludeDescendants: filterIncludeDescendants,
                filterIncludeConnectedAccounts: filterIncludeConnectedAccounts,
                filterIncludeBreakdown: filterIncludeBreakdown,
                filterVersions: filterVersions,
                pageLimit: pageLimit,
                pageNextRecordId: pageNextRecordId
            )
        )
    }
}
