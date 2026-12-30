public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_19
public import Datadog_Types_6

extension Datadog.Path.V2.Logs.Config.RestrictionQuery {
    public struct Roles: Sendable {
        package let contract: DatadogContracts.API
        package let restrictionQueryId: String
    }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQuery {
    public var roles: Datadog.Path.V2.Logs.Config.RestrictionQuery.Roles { .init(contract: contract, restrictionQueryId: restrictionQueryId) }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQuery.Roles {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.RestrictionQueryRolesResponse {
        try await self.contract.v2.logs.config.restrictionQueries.roles.list(
            restrictionQueryId: self.restrictionQueryId,
            DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.RelationshipToRoleData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.logs.config.restrictionQueries.roles.create(
            restrictionQueryId: self.restrictionQueryId,
            DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Create(data: data)
        )
    }

    public func delete(data: Datadog.RelationshipToRoleData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.logs.config.restrictionQueries.roles.delete(
            restrictionQueryId: self.restrictionQueryId,
            DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Delete(data: data)
        )
    }
}
