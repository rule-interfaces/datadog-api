public import Datadog_Calls_1
import Datadog_Contracts_21

extension Datadog.Path.V2.User {
    public struct Memberships: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var memberships: Datadog.Path.V2.User.Memberships { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.Memberships {
    public func list() async throws(Datadog.Failure) -> Datadog.UserTeamsResponse { try await self.contract.v2.users.memberships.list(userId: self.userId) }
}
