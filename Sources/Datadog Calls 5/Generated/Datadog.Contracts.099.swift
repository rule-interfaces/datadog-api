public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics {
    public struct Variables: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics {
    public var variables: Datadog.Path.V2.Synthetics.Variables { .init(contract: contract) }
}
