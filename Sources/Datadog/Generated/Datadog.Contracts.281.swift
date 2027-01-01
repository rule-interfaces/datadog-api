public import Datadog_Calls_1

extension Datadog.Path.V1.Monitor {
    public struct Groups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Monitor {
    public var groups: Datadog.Path.V1.Monitor.Groups { .init(contract: contract) }
}
