public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_15

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var delete: Datadog.Path.V1.Synthetics.Tests.Delete { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Delete {
    public func callAsFunction(forceDeleteDependencies: Bool? = nil, publicIds: [String]? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsDeleteTestsResponse {
        try await self.contract.v1.synthetics.tests.delete(
            DatadogContracts23.V1.Synthetics.Tests.Delete.RequestValues.CallAsFunction(forceDeleteDependencies: forceDeleteDependencies, publicIds: publicIds)
        )
    }
}
