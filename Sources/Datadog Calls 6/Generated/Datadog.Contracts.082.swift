public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_18

extension Datadog.Path.V2.User {
    public struct Permissions: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var permissions: Datadog.Path.V2.User.Permissions { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.Permissions {
    public func list() async throws(Datadog.Failure) -> Datadog.PermissionsResponse { try await self.contract.v2.users.permissions.list(userId: self.userId) }
}
