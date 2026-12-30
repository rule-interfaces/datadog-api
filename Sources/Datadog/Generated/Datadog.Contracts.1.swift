public import Datadog_Calls_1
public import Datadog_Calls_6
public import Datadog_Contracts_24
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct UserStep: Sendable {
        package let contract: DatadogContracts.API
        package let userHandle: String
    }
}

extension Datadog.Path.V1 {
    public func user(_ userHandle: String) -> Datadog.Path.V1.UserStep { .init(contract: contract, userHandle: userHandle) }
}

extension Datadog.Path.V1.UserStep {
    public func get() async throws(Datadog.Failure) -> Datadog.V1UserResponse { try await self.contract.v1.user.get(userHandle: self.userHandle) }

    public func update(
        accessRole: DatadogContracts24.V1.User.Request.Update.AccessRole? = nil,
        disabled: Bool? = nil,
        email: String? = nil,
        handle: String? = nil,
        icon: String? = nil,
        name: String? = nil,
        verified: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1UserResponse {
        try await self.contract.v1.user.update(
            userHandle: self.userHandle,
            DatadogContracts24.V1.User.Request.Update(accessRole: accessRole, disabled: disabled, email: email, handle: handle, icon: icon, name: name, verified: verified)
        )
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.UserDisableResponse { try await self.contract.v1.user.delete(userHandle: self.userHandle) }
}
