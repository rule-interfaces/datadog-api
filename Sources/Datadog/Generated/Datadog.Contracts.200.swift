public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.User {
    public struct Invitations: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var invitations: Datadog.Path.V2.User.Invitations { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.Invitations {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.users.invitations.delete(userId: self.userId) }
}
