public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod {
    public struct AuthMethod: Sendable {
        package let contract: DatadogContracts.API
        package let authMethodId: String
    }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod {
    public func authMethod(_ authMethodId: String) -> Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod.AuthMethod { .init(contract: contract, authMethodId: authMethodId) }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod.AuthMethod {
    public func get() async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse {
        try await self.contract.v2.integration.webhooks.configuration.authMethod.oauth2ClientCredentials.get(authMethodId: self.authMethodId)
    }

    public func update(data: Datadog.WebhooksOAuth2ClientCredentialsUpdateData) async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse {
        try await self.contract.v2.integration.webhooks.configuration.authMethod.oauth2ClientCredentials.update(
            authMethodId: self.authMethodId,
            DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.webhooks.configuration.authMethod.oauth2ClientCredentials.delete(authMethodId: self.authMethodId) }
}
