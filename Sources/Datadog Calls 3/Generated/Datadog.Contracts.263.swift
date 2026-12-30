public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_24

extension Datadog.Path.V2.ReferenceTables {
    public struct Tables: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ReferenceTables {
    public var tables: Datadog.Path.V2.ReferenceTables.Tables { .init(contract: contract) }
}

extension Datadog.Path.V2.ReferenceTables.Tables {
    public func list(
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        sort: String? = nil,
        filterStatus: String? = nil,
        filterTableNameExact: String? = nil,
        filterTableNameContains: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.TableResultV2Array {
        try await self.contract.v2.referenceTables.tables.list(
            DatadogContracts17.V2.ReferenceTables.Tables.Request.ListQuery(
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                sort: sort,
                filterStatus: filterStatus,
                filterTableNameExact: filterTableNameExact,
                filterTableNameContains: filterTableNameContains
            )
        )
    }

    public func create(data: Datadog.CreateTableRequestData? = nil) async throws(Datadog.Failure) -> Datadog.TableResultV2 {
        try await self.contract.v2.referenceTables.tables.create(DatadogContracts17.V2.ReferenceTables.Tables.Request.Create(data: data))
    }
}
