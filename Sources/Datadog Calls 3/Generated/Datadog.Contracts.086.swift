public import Datadog_Calls_1

extension Datadog.Path.V2.Logs {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs {
    public var config: Datadog.Path.V2.Logs.Config { .init(contract: contract) }
}
