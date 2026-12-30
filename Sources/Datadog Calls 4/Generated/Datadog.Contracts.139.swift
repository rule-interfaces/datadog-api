public import Datadog_Calls_1
public import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_21

extension Datadog.Path.V2.Security {
    public struct VulnerableAssets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var vulnerableAssets: Datadog.Path.V2.Security.VulnerableAssets { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.VulnerableAssets {
    public func list(
        pageToken: String? = nil,
        pageNumber: Int64? = nil,
        filterName: String? = nil,
        filterType: DatadogContracts2.V2.Security.VulnerableAssets.Request.ListQuery.FilterType? = nil,
        filterVersionFirst: String? = nil,
        filterVersionLast: String? = nil,
        filterRepositoryUrl: String? = nil,
        filterRisksInProduction: Bool? = nil,
        filterRisksUnderAttack: Bool? = nil,
        filterRisksIsPubliclyAccessible: Bool? = nil,
        filterRisksHasPrivilegedAccess: Bool? = nil,
        filterRisksHasAccessToSensitiveData: Bool? = nil,
        filterEnvironments: String? = nil,
        filterTeams: String? = nil,
        filterArch: String? = nil,
        filterOperatingSystemName: String? = nil,
        filterOperatingSystemVersion: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListVulnerableAssetsResponse {
        try await self.contract.v2.security.vulnerableAssets.list(
            DatadogContracts2.V2.Security.VulnerableAssets.Request.ListQuery(
                pageToken: pageToken,
                pageNumber: pageNumber,
                filterName: filterName,
                filterType: filterType,
                filterVersionFirst: filterVersionFirst,
                filterVersionLast: filterVersionLast,
                filterRepositoryUrl: filterRepositoryUrl,
                filterRisksInProduction: filterRisksInProduction,
                filterRisksUnderAttack: filterRisksUnderAttack,
                filterRisksIsPubliclyAccessible: filterRisksIsPubliclyAccessible,
                filterRisksHasPrivilegedAccess: filterRisksHasPrivilegedAccess,
                filterRisksHasAccessToSensitiveData: filterRisksHasAccessToSensitiveData,
                filterEnvironments: filterEnvironments,
                filterTeams: filterTeams,
                filterArch: filterArch,
                filterOperatingSystemName: filterOperatingSystemName,
                filterOperatingSystemVersion: filterOperatingSystemVersion
            )
        )
    }
}
