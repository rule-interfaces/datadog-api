public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public struct Webhooks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public var webhooks: Datadog.Path.V1.Integration.Webhooks.Configuration.Webhooks { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration.Webhooks {
    public func create(
        name: String,
        url: String,
        customHeaders: String? = nil,
        encodeAs: DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create.EncodeAs? = nil,
        payload: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.WebhooksIntegration {
        try await self.contract.v1.integration.webhooks.configuration.webhooks.create(
            DatadogContracts14.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create(name: name, url: url, customHeaders: customHeaders, encodeAs: encodeAs, payload: payload)
        )
    }
}
