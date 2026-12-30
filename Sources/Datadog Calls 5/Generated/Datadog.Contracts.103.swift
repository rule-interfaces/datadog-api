public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Synthetics {
    public struct Suite: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics {
    public func suite(_ publicId: String) -> Datadog.Path.V2.Synthetics.Suite { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Suite {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse { try await self.contract.v2.synthetics.suites.get(publicId: self.publicId) }

    public func replace(data: Datadog.SuiteCreateEdit) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse {
        try await self.contract.v2.synthetics.suites.replace(publicId: self.publicId, DatadogContracts20.V2.Synthetics.Suites.Request.Replace(data: data))
    }
}
