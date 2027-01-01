public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19

extension Datadog.Path.V2.Synthetics.Test {
    public struct ParentSuites: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public var parentSuites: Datadog.Path.V2.Synthetics.Test.ParentSuites { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.ParentSuites {
    public func list() async throws(Datadog.Failure) -> Datadog.SyntheticsTestParentSuitesResponse { try await self.contract.v2.synthetics.tests.parentSuites.list(publicId: self.publicId) }
}
