public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23

extension Datadog.Path.V2.Integration.GoogleChat {
    public struct Organizations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.GoogleChat {
    public var organizations: Datadog.Path.V2.Integration.GoogleChat.Organizations { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.GoogleChat.Organizations {
    public func list() async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationsResponse { try await self.contract.v2.integration.googleChat.organizations.list() }
}
