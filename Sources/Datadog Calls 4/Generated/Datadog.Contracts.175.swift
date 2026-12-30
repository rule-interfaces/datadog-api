public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_24

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression {
    public struct VersionHistory: Sendable {
        package let contract: DatadogContracts.API
        package let suppressionId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression {
    public var versionHistory: Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression.VersionHistory { .init(contract: contract, suppressionId: suppressionId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression.VersionHistory {
    public func get(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.GetSuppressionVersionHistoryResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.versionHistory.get(
            suppressionId: self.suppressionId,
            DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory.Request.GetQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
