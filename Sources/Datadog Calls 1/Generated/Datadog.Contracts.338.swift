public import Datadog_Types

extension Datadog.Path.V2.Experiments {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var results: Datadog.Path.V2.Experiments.Results { .init(contract: contract) }
}
