public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Synthetics.Suites {
    public struct BulkDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Suites {
    public var bulkDelete: Datadog.Path.V2.Synthetics.Suites.BulkDelete { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Suites.BulkDelete {
    public func callAsFunction(data: Datadog.DeletedSuitesRequestDelete) async throws(Datadog.Failure) -> Datadog.DeletedSuitesResponse {
        try await self.contract.v2.synthetics.suites.bulkDelete(DatadogContracts12.V2.Synthetics.Suites.BulkDelete.RequestValues.CallAsFunction(data: data))
    }
}
