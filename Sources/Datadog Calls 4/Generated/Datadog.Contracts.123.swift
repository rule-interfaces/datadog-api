public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22

extension Datadog.Path.V2.Security {
    public struct ScannedAssetsMetadata: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var scannedAssetsMetadata: Datadog.Path.V2.Security.ScannedAssetsMetadata { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.ScannedAssetsMetadata {
    public func list(
        pageToken: String? = nil,
        pageNumber: Int64? = nil,
        filterAssetType: DatadogContracts1.V2.Security.ScannedAssetsMetadata.Request.ListQuery.FilterAssetType? = nil,
        filterAssetName: String? = nil,
        filterLastSuccessOrigin: String? = nil,
        filterLastSuccessEnv: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ScannedAssetsMetadata {
        try await self.contract.v2.security.scannedAssetsMetadata.list(
            DatadogContracts1.V2.Security.ScannedAssetsMetadata.Request.ListQuery(
                pageToken: pageToken,
                pageNumber: pageNumber,
                filterAssetType: filterAssetType,
                filterAssetName: filterAssetName,
                filterLastSuccessOrigin: filterLastSuccessOrigin,
                filterLastSuccessEnv: filterLastSuccessEnv
            )
        )
    }
}
