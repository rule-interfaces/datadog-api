public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Integration.Webhooks.Configuration {
    public struct AuthMethod: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration {
    public var authMethod: Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.WebhooksAuthMethodsResponse {
        try await self.contract.v2.integration.webhooks.configuration.authMethod.list(DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Request.ListQuery(include: include))
    }
}
