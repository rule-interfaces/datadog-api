public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_8

extension Datadog.Path.V2.ReferenceTables.Table {
    public struct Rows: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.ReferenceTables.Table {
    public var rows: Datadog.Path.V2.ReferenceTables.Table.Rows { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.ReferenceTables.Table.Rows {
    public func get(rowId: [String]) async throws(Datadog.Failure) -> Datadog.TableRowResourceArray {
        try await self.contract.v2.referenceTables.tables.rows.get(id: self.id, DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.GetQuery(rowId: rowId))
    }

    public func create(data: [Datadog.BatchUpsertRowsRequestData]) async throws(Datadog.Failure) {
        try await self.contract.v2.referenceTables.tables.rows.create(id: self.id, DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Create(data: data))
    }

    public func delete(data: [Datadog.TableRowResourceIdentifier]) async throws(Datadog.Failure) {
        try await self.contract.v2.referenceTables.tables.rows.delete(id: self.id, DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Delete(data: data))
    }
}
