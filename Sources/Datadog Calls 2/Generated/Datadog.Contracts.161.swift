public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct OpenaiModelInference: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var openaiModelInference: Datadog.Path.V2.IntegrationInterfaces.OpenaiModelInference { .init(contract: contract) }
}
