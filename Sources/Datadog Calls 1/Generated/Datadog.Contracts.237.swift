import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct CurrentUser: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var currentUser: Datadog.Path.V2.CurrentUser { .init(contract: contract) }
}

extension Datadog.Path.V2.CurrentUser {
    public func get() async throws(Datadog.Failure) -> Datadog.UserResponse { try await self.contract.v2.currentUser.get() }

    public func update(data: Datadog.UserUpdateData) async throws(Datadog.Failure) -> Datadog.UserResponse {
        try await self.contract.v2.currentUser.update(DatadogContracts7.V2.CurrentUser.Request.Update(data: data))
    }
}
