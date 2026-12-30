public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Usage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var usage: Datadog.Path.V2.Usage { .init(contract: contract) }
}
