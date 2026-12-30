public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1.Synthetics {
    public struct Tests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var tests: Datadog.Path.V1.Synthetics.Tests { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsListTestsResponse {
        try await self.contract.v1.synthetics.tests.list(DatadogContracts23.V1.Synthetics.Tests.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }
}
