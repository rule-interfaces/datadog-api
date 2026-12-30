public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Usage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var usage: Datadog.Path.V1.Usage { .init(contract: contract) }
}
