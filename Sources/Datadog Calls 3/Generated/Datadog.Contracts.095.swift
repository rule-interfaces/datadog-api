public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_19

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public struct UserStep: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public func user(_ userId: String) -> Datadog.Path.V2.Logs.Config.RestrictionQueries.UserStep { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries.UserStep {
    public func get() async throws(Datadog.Failure) -> Datadog.RestrictionQueryListResponse { try await self.contract.v2.logs.config.restrictionQueries.user.get(userId: self.userId) }
}
