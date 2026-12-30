public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_24

extension Datadog.Path.V2.ReferenceTables {
    public struct Table: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.ReferenceTables {
    public func table(_ id: String) -> Datadog.Path.V2.ReferenceTables.Table { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.ReferenceTables.Table {
    public func get() async throws(Datadog.Failure) -> Datadog.TableResultV2 { try await self.contract.v2.referenceTables.tables.get(id: self.id) }

    public func update(data: Datadog.PatchTableRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.referenceTables.tables.update(id: self.id, DatadogContracts17.V2.ReferenceTables.Tables.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.referenceTables.tables.delete(id: self.id) }
}
