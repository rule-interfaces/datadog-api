public import Datadog_Calls_1
import Datadog_Contracts_14

extension Datadog.Path.V1.Synthetics.Test {
    public struct Result: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
        package let resultId: String
    }
}

extension Datadog.Path.V1.Synthetics.Test {
    public func result(_ resultId: String) -> Datadog.Path.V1.Synthetics.Test.Result { .init(contract: contract, publicId: publicId, resultId: resultId) }
}

extension Datadog.Path.V1.Synthetics.Test.Result {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsAPITestResultFull {
        try await self.contract.v1.synthetics.tests.results.get(publicId: self.publicId, resultId: self.resultId)
    }
}
