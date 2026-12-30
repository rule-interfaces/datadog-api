public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod {
    public struct Oauth2ClientCredentials: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod {
    public var oauth2ClientCredentials: Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials {
    public func create(data: Datadog.WebhooksOAuth2ClientCredentialsCreateData) async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse {
        try await self.contract.v2.integration.webhooks.configuration.authMethod.oauth2ClientCredentials.create(
            DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Create(data: data)
        )
    }
}
