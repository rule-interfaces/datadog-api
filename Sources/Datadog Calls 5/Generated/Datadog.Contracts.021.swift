public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_19
public import Datadog_Types_19
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Sourcemaps: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var sourcemaps: Datadog.Path.V2.Sourcemaps { .init(contract: contract) }
}

extension Datadog.Path.V2.Sourcemaps {
    public func get(
        debugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filename: String? = nil,
        service: String? = nil,
        version: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SourcemapFileResponse {
        try await self.contract.v2.sourcemaps.get(DatadogContracts19.V2.Sourcemaps.Request.GetQuery(debugId: debugId, filename: filename, service: service, version: version))
    }

    public func delete(
        mapkind: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.Mapkind,
        dryRun: Bool,
        symbolType: DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery.SymbolType? = nil,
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
        try await self.contract.v2.sourcemaps.delete(
            DatadogContracts19.V2.Sourcemaps.Request.DeleteQuery(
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
