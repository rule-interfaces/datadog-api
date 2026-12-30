public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Synthetics.Suite {
    public struct Jsonpatch: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Suite {
    public var jsonpatch: Datadog.Path.V2.Synthetics.Suite.Jsonpatch { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Suite.Jsonpatch {
    public func update(data: Datadog.SuiteJsonPatchRequestData) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse {
        try await self.contract.v2.synthetics.suites.jsonpatch.update(publicId: self.publicId, DatadogContracts20.V2.Synthetics.Suites.Jsonpatch.Request.Update(data: data))
    }
}
