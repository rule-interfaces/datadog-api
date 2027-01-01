public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct OpenaiCodex: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var openaiCodex: Datadog.Path.V2.IntegrationInterfaces.OpenaiCodex { .init(contract: contract) }
}
