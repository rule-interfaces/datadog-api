public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_23

extension Datadog.Path.V2.Roles {
    public struct Templates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Roles {
    public var templates: Datadog.Path.V2.Roles.Templates { .init(contract: contract) }
}

extension Datadog.Path.V2.Roles.Templates {
    public func list() async throws(Datadog.Failure) -> Datadog.RoleTemplateArray { try await self.contract.v2.roles.templates.list() }
}
