public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2.User {
    public struct Orgs: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var orgs: Datadog.Path.V2.User.Orgs { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.Orgs {
    public func list() async throws(Datadog.Failure) -> Datadog.UserResponse { try await self.contract.v2.users.orgs.list(userId: self.userId) }
}
