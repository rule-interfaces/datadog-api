public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_14

extension Datadog.Path.V1.Slo {
    public struct BulkDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Slo {
    public var bulkDelete: Datadog.Path.V1.Slo.BulkDelete { .init(contract: contract) }
}

extension Datadog.Path.V1.Slo.BulkDelete {
    public func callAsFunction(_ request: [String: [DatadogContracts14.V1.Slo.BulkDelete.RequestValues.CallAsFunctionBody]]) async throws(Datadog.Failure) -> Datadog.SLOBulkDeleteResponse {
        try await self.contract.v1.slo.bulkDelete(request)
    }
}
