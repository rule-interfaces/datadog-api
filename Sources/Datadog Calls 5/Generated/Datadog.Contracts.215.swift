public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct IntegrationStep: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
    }
}

extension Datadog.Path.V2 {
    public func integration(_ integration: String) -> Datadog.Path.V2.IntegrationStep { .init(contract: contract, integration: integration) }
}
