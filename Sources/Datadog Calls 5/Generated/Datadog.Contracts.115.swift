public import Datadog_Calls_1
import Datadog_Contracts_20

extension Datadog.Path.V2.Synthetics.Test {
    public struct Version: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
        package let versionNumber: Int64
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public func version(_ versionNumber: Int64) -> Datadog.Path.V2.Synthetics.Test.Version { .init(contract: contract, publicId: publicId, versionNumber: versionNumber) }
}

extension Datadog.Path.V2.Synthetics.Test.Version {
    public func get(includeChangeMetadata: Bool? = nil, onlyCheckExistence: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTestVersionResponse {
        try await self.contract.v2.synthetics.tests.versionHistory.get(
            publicId: self.publicId,
            versionNumber: self.versionNumber,
            DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.GetQuery(includeChangeMetadata: includeChangeMetadata, onlyCheckExistence: onlyCheckExistence)
        )
    }
}
