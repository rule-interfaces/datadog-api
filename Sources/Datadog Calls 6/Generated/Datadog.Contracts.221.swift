public import Datadog_Calls_1
public import Datadog_Contracts_24
public import Datadog_Types_15

extension Datadog.Path.V1 {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var user: Datadog.Path.V1.User { .init(contract: contract) }
}

extension Datadog.Path.V1.User {
    public func list() async throws(Datadog.Failure) -> Datadog.UserListResponse { try await self.contract.v1.user.list() }

    public func create(
        accessRole: DatadogContracts24.V1.User.Request.Create.AccessRole? = nil,
        disabled: Bool? = nil,
        email: String? = nil,
        handle: String? = nil,
        icon: String? = nil,
        name: String? = nil,
        verified: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1UserResponse {
        try await self.contract.v1.user.create(
            DatadogContracts24.V1.User.Request.Create(accessRole: accessRole, disabled: disabled, email: email, handle: handle, icon: icon, name: name, verified: verified)
        )
    }
}
