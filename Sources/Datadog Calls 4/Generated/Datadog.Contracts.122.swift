public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_24

extension Datadog.Path.V2.Security {
    public struct Sboms: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var sboms: Datadog.Path.V2.Security.Sboms { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Sboms {
    public func list(
        pageToken: String? = nil,
        pageNumber: Int64? = nil,
        filterAssetType: DatadogContracts1.V2.Security.Sboms.Request.ListQuery.FilterAssetType? = nil,
        filterAssetName: String? = nil,
        filterPackageName: String? = nil,
        filterPackageVersion: String? = nil,
        filterLicenseName: String? = nil,
        filterLicenseType: DatadogContracts1.V2.Security.Sboms.Request.ListQuery.FilterLicenseType? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListAssetsSBOMsResponse {
        try await self.contract.v2.security.sboms.list(
            DatadogContracts1.V2.Security.Sboms.Request.ListQuery(
                pageToken: pageToken,
                pageNumber: pageNumber,
                filterAssetType: filterAssetType,
                filterAssetName: filterAssetName,
                filterPackageName: filterPackageName,
                filterPackageVersion: filterPackageVersion,
                filterLicenseName: filterLicenseName,
                filterLicenseType: filterLicenseType
            )
        )
    }
}
