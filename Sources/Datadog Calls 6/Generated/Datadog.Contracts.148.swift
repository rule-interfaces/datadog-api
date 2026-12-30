public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct LogsQueries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var logsQueries: Datadog.Path.V1.LogsQueries { .init(contract: contract) }
}
