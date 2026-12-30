public import Datadog_Calls_1
import Datadog_Contracts_20

extension Datadog.Path.V2.Synthetics.Test {
    public struct VersionHistory: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public var versionHistory: Datadog.Path.V2.Synthetics.Test.VersionHistory { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Test.VersionHistory {
    public func list(lastVersionNumber: Int64? = nil, limit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTestVersionHistoryResponse {
        try await self.contract.v2.synthetics.tests.versionHistory.list(
            publicId: self.publicId,
            DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.ListQuery(lastVersionNumber: lastVersionNumber, limit: limit)
        )
    }
}
