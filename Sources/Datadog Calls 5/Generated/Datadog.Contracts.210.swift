public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_24

extension Datadog.Path.V2.Case {
    public struct Timelines: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var timelines: Datadog.Path.V2.Case.Timelines { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Timelines {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sortAscending: Bool? = nil, parentCellId: String? = nil) async throws(Datadog.Failure) -> Datadog.TimelineResponse {
        try await self.contract.v2.casesValue.timelines.list(
            caseId: self.caseId,
            DatadogContracts5.V2.CasesValue.Timelines.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sortAscending: sortAscending, parentCellId: parentCellId)
        )
    }
}
