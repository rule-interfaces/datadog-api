public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_24

extension Datadog.Path.V2.Security {
    public struct AssetType: Sendable {
        package let contract: DatadogContracts.API
        package let assetType: String
    }
}

extension Datadog.Path.V2.Security {
    public func assetType(_ assetType: String) -> Datadog.Path.V2.Security.AssetType { .init(contract: contract, assetType: assetType) }
}

extension Datadog.Path.V2.Security.AssetType {
    public func get(
        filterAssetName: String,
        filterRepoDigest: String? = nil,
        extFormat: DatadogContracts1.V2.Security.Sboms.Request.GetQuery.ExtFormat? = nil
    ) async throws(Datadog.Failure) -> Datadog.GetSBOMResponse {
        try await self.contract.v2.security.sboms.get(
            assetType: self.assetType,
            DatadogContracts1.V2.Security.Sboms.Request.GetQuery(filterAssetName: filterAssetName, filterRepoDigest: filterRepoDigest, extFormat: extFormat)
        )
    }
}
