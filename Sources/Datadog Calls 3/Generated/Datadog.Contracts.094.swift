public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_19

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public struct RoleStep: Sendable {
        package let contract: DatadogContracts.API
        package let roleId: String
    }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public func role(_ roleId: String) -> Datadog.Path.V2.Logs.Config.RestrictionQueries.RoleStep { .init(contract: contract, roleId: roleId) }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries.RoleStep {
    public func get() async throws(Datadog.Failure) -> Datadog.RestrictionQueryListResponse { try await self.contract.v2.logs.config.restrictionQueries.role.get(roleId: self.roleId) }
}
