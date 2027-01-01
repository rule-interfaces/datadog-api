public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics {
    public struct Test: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics {
    public func test(_ publicId: String) -> Datadog.Path.V1.Synthetics.Test { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Test {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsTestDetailsWithoutSteps { try await self.contract.v1.synthetics.tests.get(publicId: self.publicId) }

    public func update(data: [Datadog.SyntheticsPatchTestOperation]? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTestDetails {
        try await self.contract.v1.synthetics.tests.update(publicId: self.publicId, DatadogContracts14.V1.Synthetics.Tests.Request.Update(data: data))
    }
}
