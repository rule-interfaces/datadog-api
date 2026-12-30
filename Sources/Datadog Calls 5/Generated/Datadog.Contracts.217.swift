public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_16

extension Datadog.Path.V2.IntegrationStep {
    public struct Schema: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
    }
}

extension Datadog.Path.V2.IntegrationStep {
    public var schema: Datadog.Path.V2.IntegrationStep.Schema { .init(contract: contract, integration: integration) }
}

extension Datadog.Path.V2.IntegrationStep.Schema {
    public func get() async throws(Datadog.Failure) -> Datadog.CloudIntegrationSchemaResponse { try await self.contract.v2.cloudIntegration.schema.get(integration: self.integration) }
}
