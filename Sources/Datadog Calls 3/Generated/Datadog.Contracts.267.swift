public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_17

extension Datadog.Path.V2.ReferenceTables.Table.Rows {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.ReferenceTables.Table.Rows {
    public var list: Datadog.Path.V2.ReferenceTables.Table.Rows.List { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.ReferenceTables.Table.Rows.List {
    public func callAsFunction(pageLimit: Int64? = nil, pageContinuationToken: String? = nil) async throws(Datadog.Failure) -> Datadog.ListRowsResponse {
        try await self.contract.v2.referenceTables.tables.rows.list(
            id: self.id,
            DatadogContracts17.V2.ReferenceTables.Tables.Rows.List.RequestValues.CallAsFunctionQuery(pageLimit: pageLimit, pageContinuationToken: pageContinuationToken)
        )
    }
}
