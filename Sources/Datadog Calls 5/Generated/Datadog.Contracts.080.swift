public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19

extension Datadog.Path.V2.Synthetics.ApiMultistep {
    public struct Subtest: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.ApiMultistep {
    public func subtest(_ publicId: String) -> Datadog.Path.V2.Synthetics.ApiMultistep.Subtest { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.ApiMultistep.Subtest {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsApiMultistepSubtestsResponse { try await self.contract.v2.synthetics.apiMultistep.subtests.get(publicId: self.publicId) }
}
