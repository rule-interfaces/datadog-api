public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public struct CustomVariable: Sendable {
        package let contract: DatadogContracts.API
        package let customVariableName: String
    }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration {
    public func customVariable(_ customVariableName: String) -> Datadog.Path.V1.Integration.Webhooks.Configuration.CustomVariable { .init(contract: contract, customVariableName: customVariableName) }
}

extension Datadog.Path.V1.Integration.Webhooks.Configuration.CustomVariable {
    public func get() async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse {
        try await self.contract.v1.integration.webhooks.configuration.customVariables.get(customVariableName: self.customVariableName)
    }

    public func update(isSecret: Bool? = nil, name: String? = nil, value: String? = nil) async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse {
        try await self.contract.v1.integration.webhooks.configuration.customVariables.update(
            customVariableName: self.customVariableName,
            DatadogContracts22.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Update(isSecret: isSecret, name: name, value: value)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.integration.webhooks.configuration.customVariables.delete(customVariableName: self.customVariableName) }
}
