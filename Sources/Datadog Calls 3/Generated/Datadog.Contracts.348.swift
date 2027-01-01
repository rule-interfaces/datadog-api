public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Synthetics.Tests {
    public struct BulkDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Tests {
    public var bulkDelete: Datadog.Path.V2.Synthetics.Tests.BulkDelete { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Tests.BulkDelete {
    public func callAsFunction(data: Datadog.DeletedTestsRequestDelete) async throws(Datadog.Failure) -> Datadog.DeletedTestsResponse {
        try await self.contract.v2.synthetics.tests.bulkDelete(DatadogContracts12.V2.Synthetics.Tests.BulkDelete.RequestValues.CallAsFunction(data: data))
    }
}
