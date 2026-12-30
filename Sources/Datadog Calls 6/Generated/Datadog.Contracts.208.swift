public import Datadog_Calls_1
public import Datadog_Contracts_23

extension Datadog.Path.V1.Synthetics.Test {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics.Test {
    public var status: Datadog.Path.V1.Synthetics.Test.Status { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Test.Status {
    public func update(newStatus: DatadogContracts23.V1.Synthetics.Tests.Status.Request.Update.NewStatus? = nil) async throws(Datadog.Failure) -> Bool {
        try await self.contract.v1.synthetics.tests.status.update(publicId: self.publicId, DatadogContracts23.V1.Synthetics.Tests.Status.Request.Update(newStatus: newStatus))
    }
}
