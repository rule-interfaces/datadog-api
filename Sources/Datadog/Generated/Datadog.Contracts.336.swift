public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_15
public import Datadog_Types_17
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct HourlyAttribution: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var hourlyAttribution: Datadog.Path.V1.Usage.HourlyAttribution { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.HourlyAttribution {
    public func get(
        startHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        usageType: DatadogContracts15.V1.Usage.HourlyAttribution.Request.GetQuery.UsageType,
        endHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextRecordId: String? = nil,
        tagBreakdownKeys: String? = nil,
        includeDescendants: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.HourlyUsageAttributionResponse {
        try await self.contract.v1.usage.hourlyAttribution.get(
            DatadogContracts15.V1.Usage.HourlyAttribution.Request.GetQuery(
                startHr: startHr,
                usageType: usageType,
                endHr: endHr,
                nextRecordId: nextRecordId,
                tagBreakdownKeys: tagBreakdownKeys,
                includeDescendants: includeDescendants
            )
        )
    }
}
