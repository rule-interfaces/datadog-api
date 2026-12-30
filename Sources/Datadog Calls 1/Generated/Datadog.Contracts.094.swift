import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Cases {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var bulk: Datadog.Path.V2.Cases.Bulk { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Bulk {
    public func create(data: Datadog.CaseBulkUpdateRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.bulk.create(DatadogContracts5.V2.CasesValue.Bulk.Request.Create(data: data))
    }
}
