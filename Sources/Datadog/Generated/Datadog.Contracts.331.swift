public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Tags: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var tags: Datadog.Path.V1.Tags { .init(contract: contract) }
}
