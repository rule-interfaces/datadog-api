public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2 {
    public func user(_ userId: String) -> Datadog.Path.V2.User { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User {
    public func get() async throws(Datadog.Failure) -> Datadog.UserResponse { try await self.contract.v2.users.get(userId: self.userId) }

    public func update(data: Datadog.UserUpdateData) async throws(Datadog.Failure) -> Datadog.UserResponse {
        try await self.contract.v2.users.update(userId: self.userId, DatadogContracts13.V2.Users.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.users.delete(userId: self.userId) }
}
