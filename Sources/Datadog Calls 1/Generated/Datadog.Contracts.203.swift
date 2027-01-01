public import Coder
public import Datadog_Contracts_2
public import Datadog_Types_18
public import IETF_RFC_3339

extension Datadog.Path.V2.CostByTag {
    public struct MonthlyCostAttribution: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CostByTag {
    public var monthlyCostAttribution: Datadog.Path.V2.CostByTag.MonthlyCostAttribution { .init(contract: contract) }
}

extension Datadog.Path.V2.CostByTag.MonthlyCostAttribution {
    public func list(
        startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: String,
        endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortDirection: DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery.SortDirection? = nil,
        sortName: String? = nil,
        tagBreakdownKeys: String? = nil,
        nextRecordId: String? = nil,
        includeDescendants: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.MonthlyCostAttributionResponse {
        try await self.contract.v2.costByTag.monthlyCostAttribution.list(
            DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery(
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
