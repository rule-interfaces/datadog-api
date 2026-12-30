public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Logs.Config {
    public struct RestrictionQueries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config {
    public var restrictionQueries: Datadog.Path.V2.Logs.Config.RestrictionQueries { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionQueryListResponse {
        try await self.contract.v2.logs.config.restrictionQueries.list(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }

    public func create(data: Datadog.RestrictionQueryCreateData? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse {
        try await self.contract.v2.logs.config.restrictionQueries.create(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Create(data: data))
    }
}
