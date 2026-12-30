public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Config {
    public struct Archive: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config {
    public var archive: Datadog.Path.V2.Rum.Config.Archive { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config.Archive {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigListResponse {
        try await self.contract.v2.rum.config.archive.list(DatadogContracts18.V2.Rum.Config.Archive.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }
}
