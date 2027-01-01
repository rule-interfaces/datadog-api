public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public struct CustomVariables: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public var customVariables: Datadog.Path.V1.Integration.Webhooks.Configuration.CustomVariables { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration.CustomVariables {
    public func create(isSecret: Bool, name: String, value: String) async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse {
        try await self.contract.v1.integration.webhooks.configuration.customVariables.create(
            DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Create(isSecret: isSecret, name: name, value: value)
        )
    }
}
