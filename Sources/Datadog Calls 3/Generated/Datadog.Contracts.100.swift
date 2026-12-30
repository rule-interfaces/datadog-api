public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.Logs.Config {
    public struct RestrictionQuery: Sendable {
        package let contract: DatadogContracts.API
        package let restrictionQueryId: String
    }
}

extension Datadog.Path.V2.Logs.Config {
    public func restrictionQuery(_ restrictionQueryId: String) -> Datadog.Path.V2.Logs.Config.RestrictionQuery { .init(contract: contract, restrictionQueryId: restrictionQueryId) }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQuery {
    public func get() async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithRelationshipsResponse {
        try await self.contract.v2.logs.config.restrictionQueries.get(restrictionQueryId: self.restrictionQueryId)
    }

    public func replace(data: Datadog.RestrictionQueryUpdateData? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse {
        try await self.contract.v2.logs.config.restrictionQueries.replace(restrictionQueryId: self.restrictionQueryId, DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Replace(data: data))
    }

    public func update(data: Datadog.RestrictionQueryUpdateData? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse {
        try await self.contract.v2.logs.config.restrictionQueries.update(restrictionQueryId: self.restrictionQueryId, DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.logs.config.restrictionQueries.delete(restrictionQueryId: self.restrictionQueryId) }
}
