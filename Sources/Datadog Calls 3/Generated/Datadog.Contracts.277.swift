public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_12
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Sourcemaps {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Sourcemaps {
    public var list: Datadog.Path.V2.Sourcemaps.List { .init(contract: contract) }
}

extension Datadog.Path.V2.Sourcemaps.List {
    public func callAsFunction(
        searchBy: String? = nil,
        mapkind: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.Mapkind? = nil,
        symbolType: DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery.SymbolType? = nil,
        pageAfter: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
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
        filterDebugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterGnuBuildId: String? = nil,
        filterGoBuildId: String? = nil,
        filterFileHash: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListSourcemapsResponse {
        try await self.contract.v2.sourcemaps.list(
            DatadogContracts12.V2.Sourcemaps.List.RequestValues.CallAsFunctionQuery(
                searchBy: searchBy,
                mapkind: mapkind,
                symbolType: symbolType,
                pageAfter: pageAfter,
                pageSize: pageSize,
                pageNumber: pageNumber,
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
