public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public struct Webhook: Sendable {
        package let contract: DatadogContracts.API
        package let webhookName: String
    }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public func webhook(_ webhookName: String) -> Datadog.Path.V1.Integration.Webhooks.Configuration.Webhook { .init(contract: contract, webhookName: webhookName) }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration.Webhook {
    public func get() async throws(Datadog.Failure) -> Datadog.WebhooksIntegration { try await self.contract.v1.integration.webhooks.configuration.webhooks.get(webhookName: self.webhookName) }

    public func update(
        customHeaders: String? = nil,
        encodeAs: DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update.EncodeAs? = nil,
        name: String? = nil,
        payload: String? = nil,
        url: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.WebhooksIntegration {
        try await self.contract.v1.integration.webhooks.configuration.webhooks.update(
            webhookName: self.webhookName,
            DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update(customHeaders: customHeaders, encodeAs: encodeAs, name: name, payload: payload, url: url)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.integration.webhooks.configuration.webhooks.delete(webhookName: self.webhookName) }
}
