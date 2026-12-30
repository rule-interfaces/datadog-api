public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct Permissions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var permissions: Datadog.Path.V2.Permissions { .init(contract: contract) }
}

extension Datadog.Path.V2.Permissions {
    public func list(includeScopes: Bool? = nil) async throws(Datadog.Failure) -> Datadog.PermissionsResponse {
        try await self.contract.v2.permissions.list(DatadogContracts16.V2.Permissions.Request.ListQuery(includeScopes: includeScopes))
    }
}
