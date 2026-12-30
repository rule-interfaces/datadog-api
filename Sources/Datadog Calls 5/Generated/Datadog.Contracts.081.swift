public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19

extension Datadog.Path.V2.Synthetics.ApiMultistep.Subtest {
    public struct Parents: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.ApiMultistep.Subtest {
    public var parents: Datadog.Path.V2.Synthetics.ApiMultistep.Subtest.Parents { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.ApiMultistep.Subtest.Parents {
    public func list() async throws(Datadog.Failure) -> Datadog.SyntheticsApiMultistepParentTestsResponse {
        try await self.contract.v2.synthetics.apiMultistep.subtests.parents.list(publicId: self.publicId)
    }
}
