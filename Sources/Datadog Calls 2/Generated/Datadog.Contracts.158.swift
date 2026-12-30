public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct OpenaiCompliance: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var openaiCompliance: Datadog.Path.V2.IntegrationInterfaces.OpenaiCompliance { .init(contract: contract) }
}
