public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_23

extension Datadog.Path.V2.Security {
    public struct Vulnerabilities: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var vulnerabilities: Datadog.Path.V2.Security.Vulnerabilities { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Vulnerabilities {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        pageToken: String? = nil,
        pageNumber: Int64? = nil,
        filterType: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterType? = nil,
        filterCvssBaseScoreOp: Double? = nil,
        filterCvssBaseSeverity: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssBaseSeverity? = nil,
        filterCvssBaseVector: String? = nil,
        filterCvssDatadogScoreOp: Double? = nil,
        filterCvssDatadogSeverity: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterCvssDatadogSeverity? = nil,
        filterCvssDatadogVector: String? = nil,
        filterStatus: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterStatus? = nil,
        filterTool: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterTool? = nil,
        filterLibraryName: String? = nil,
        filterLibraryVersion: String? = nil,
        filterAdvisoryId: String? = nil,
        filterRisksExploitationProbability: Bool? = nil,
        filterRisksPocExploitAvailable: Bool? = nil,
        filterRisksExploitAvailable: Bool? = nil,
        filterRisksEpssScoreOp: Double? = nil,
        filterRisksEpssSeverity: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterRisksEpssSeverity? = nil,
        filterLanguage: String? = nil,
        filterEcosystem: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterEcosystem? = nil,
        filterCodeLocationLocation: String? = nil,
        filterCodeLocationFilePath: String? = nil,
        filterCodeLocationMethod: String? = nil,
        filterFixAvailable: Bool? = nil,
        filterRepoDigests: String? = nil,
        filterOrigin: String? = nil,
        filterRunningKernel: Bool? = nil,
        filterAssetName: String? = nil,
        filterAssetType: DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery.FilterAssetType? = nil,
        filterAssetVersionFirst: String? = nil,
        filterAssetVersionLast: String? = nil,
        filterAssetRepositoryUrl: String? = nil,
        filterAssetRisksInProduction: Bool? = nil,
        filterAssetRisksUnderAttack: Bool? = nil,
        filterAssetRisksIsPubliclyAccessible: Bool? = nil,
        filterAssetRisksHasPrivilegedAccess: Bool? = nil,
        filterAssetRisksHasAccessToSensitiveData: Bool? = nil,
        filterAssetEnvironments: String? = nil,
        filterAssetTeams: String? = nil,
        filterAssetArch: String? = nil,
        filterAssetOperatingSystemName: String? = nil,
        filterAssetOperatingSystemVersion: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListVulnerabilitiesResponse {
        try await self.contract.v2.security.vulnerabilities.list(
            DatadogContracts1.V2.Security.Vulnerabilities.Request.ListQuery(
                pageToken: pageToken,
                pageNumber: pageNumber,
                filterType: filterType,
                filterCvssBaseScoreOp: filterCvssBaseScoreOp,
                filterCvssBaseSeverity: filterCvssBaseSeverity,
                filterCvssBaseVector: filterCvssBaseVector,
                filterCvssDatadogScoreOp: filterCvssDatadogScoreOp,
                filterCvssDatadogSeverity: filterCvssDatadogSeverity,
                filterCvssDatadogVector: filterCvssDatadogVector,
                filterStatus: filterStatus,
                filterTool: filterTool,
                filterLibraryName: filterLibraryName,
                filterLibraryVersion: filterLibraryVersion,
                filterAdvisoryId: filterAdvisoryId,
                filterRisksExploitationProbability: filterRisksExploitationProbability,
                filterRisksPocExploitAvailable: filterRisksPocExploitAvailable,
                filterRisksExploitAvailable: filterRisksExploitAvailable,
                filterRisksEpssScoreOp: filterRisksEpssScoreOp,
                filterRisksEpssSeverity: filterRisksEpssSeverity,
                filterLanguage: filterLanguage,
                filterEcosystem: filterEcosystem,
                filterCodeLocationLocation: filterCodeLocationLocation,
                filterCodeLocationFilePath: filterCodeLocationFilePath,
                filterCodeLocationMethod: filterCodeLocationMethod,
                filterFixAvailable: filterFixAvailable,
                filterRepoDigests: filterRepoDigests,
                filterOrigin: filterOrigin,
                filterRunningKernel: filterRunningKernel,
                filterAssetName: filterAssetName,
                filterAssetType: filterAssetType,
                filterAssetVersionFirst: filterAssetVersionFirst,
                filterAssetVersionLast: filterAssetVersionLast,
                filterAssetRepositoryUrl: filterAssetRepositoryUrl,
                filterAssetRisksInProduction: filterAssetRisksInProduction,
                filterAssetRisksUnderAttack: filterAssetRisksUnderAttack,
                filterAssetRisksIsPubliclyAccessible: filterAssetRisksIsPubliclyAccessible,
                filterAssetRisksHasPrivilegedAccess: filterAssetRisksHasPrivilegedAccess,
                filterAssetRisksHasAccessToSensitiveData: filterAssetRisksHasAccessToSensitiveData,
                filterAssetEnvironments: filterAssetEnvironments,
                filterAssetTeams: filterAssetTeams,
                filterAssetArch: filterAssetArch,
                filterAssetOperatingSystemName: filterAssetOperatingSystemName,
                filterAssetOperatingSystemVersion: filterAssetOperatingSystemVersion
            )
        )
    }

    public func create(
        bomFormat: String,
        components: [Datadog.CycloneDXComponent],
        metadata: Datadog.CycloneDXMetadata,
        specVersion: String,
        vulnerabilities: [Datadog.CycloneDXVulnerability],
        version: Int64? = nil
    ) async throws(Datadog.Failure) {
        try await self.contract.v2.security.vulnerabilities.create(
            DatadogContracts1.V2.Security.Vulnerabilities.Request.Create(
                bomFormat: bomFormat,
                components: components,
                metadata: metadata,
                specVersion: specVersion,
                vulnerabilities: vulnerabilities,
                version: version
            )
        )
    }
}
