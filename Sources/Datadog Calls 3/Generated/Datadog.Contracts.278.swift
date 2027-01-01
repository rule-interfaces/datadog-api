public import Datadog_Calls_1
public import Datadog_Contracts_12
public import Datadog_Types_22

extension Datadog.Path.V2.Sourcemaps {
    public struct Restore: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Sourcemaps {
    public var restore: Datadog.Path.V2.Sourcemaps.Restore { .init(contract: contract) }
}

extension Datadog.Path.V2.Sourcemaps.Restore {
    public func update(
        mapkind: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.Mapkind,
        dryRun: Bool,
        symbolType: DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery.SymbolType? = nil,
        filterService: [String]? = nil,
        filterVersion: [String]? = nil,
        filterVariant: [String]? = nil,
        filterId: [String]? = nil,
        filterBuildId: [String]? = nil,
        filterUuid: [String]? = nil,
        filterPlatform: [String]? = nil,
        filterBuildNumber: [String]? = nil,
        filterBundleName: [String]? = nil,
        filterArch: [String]? = nil,
        filterSymbolSource: [String]? = nil,
        filterOrigin: [String]? = nil,
        filterOriginVersion: [String]? = nil,
        filterFilename: String? = nil,
        filterDebugId: String? = nil,
        filterGnuBuildId: String? = nil,
        filterGoBuildId: String? = nil,
        filterFileHash: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SourcemapsResponse {
        try await self.contract.v2.sourcemaps.restore.update(
            DatadogContracts12.V2.Sourcemaps.Restore.Request.UpdateQuery(
                mapkind: mapkind,
                dryRun: dryRun,
                symbolType: symbolType,
                filterService: filterService,
                filterVersion: filterVersion,
                filterVariant: filterVariant,
                filterId: filterId,
                filterBuildId: filterBuildId,
                filterUuid: filterUuid,
                filterPlatform: filterPlatform,
                filterBuildNumber: filterBuildNumber,
                filterBundleName: filterBundleName,
                filterArch: filterArch,
                filterSymbolSource: filterSymbolSource,
                filterOrigin: filterOrigin,
                filterOriginVersion: filterOriginVersion,
                filterFilename: filterFilename,
                filterDebugId: filterDebugId,
                filterGnuBuildId: filterGnuBuildId,
                filterGoBuildId: filterGoBuildId,
                filterFileHash: filterFileHash
            )
        )
    }
}
