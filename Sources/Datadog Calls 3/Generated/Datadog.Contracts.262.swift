public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.ReferenceTables.Queries {
    public struct BatchRows: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ReferenceTables.Queries {
    public var batchRows: Datadog.Path.V2.ReferenceTables.Queries.BatchRows { .init(contract: contract) }
}

extension Datadog.Path.V2.ReferenceTables.Queries.BatchRows {
    public func create(data: Datadog.BatchRowsQueryRequestData? = nil) async throws(Datadog.Failure) -> Datadog.BatchRowsQueryResponse {
        try await self.contract.v2.referenceTables.queries.batchRows.create(DatadogContracts17.V2.ReferenceTables.Queries.BatchRows.Request.Create(data: data))
    }
}
