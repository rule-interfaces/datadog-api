public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Logs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var logs: Datadog.Path.V1.Logs { .init(contract: contract) }
}
