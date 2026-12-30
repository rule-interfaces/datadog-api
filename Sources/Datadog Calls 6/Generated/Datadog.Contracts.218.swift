public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_24
public import Datadog_Types_18
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct MonthlyAttribution: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var monthlyAttribution: Datadog.Path.V1.Usage.MonthlyAttribution { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.MonthlyAttribution {
    public func get(
        startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.FieldsValue,
        endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortDirection: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortDirection? = nil,
        sortName: DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery.SortName? = nil,
        tagBreakdownKeys: String? = nil,
        nextRecordId: String? = nil,
        includeDescendants: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.MonthlyUsageAttributionResponse {
        try await self.contract.v1.usage.monthlyAttribution.get(
            DatadogContracts24.V1.Usage.MonthlyAttribution.Request.GetQuery(
                startMonth: startMonth,
                fields: fields,
                endMonth: endMonth,
                sortDirection: sortDirection,
                sortName: sortName,
                tagBreakdownKeys: tagBreakdownKeys,
                nextRecordId: nextRecordId,
                includeDescendants: includeDescendants
            )
        )
    }
}
