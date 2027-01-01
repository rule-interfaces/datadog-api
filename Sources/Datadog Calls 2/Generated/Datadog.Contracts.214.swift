public import Datadog_Calls_1

extension Datadog.Path.V2.Logs {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs {
    public var analytics: Datadog.Path.V2.Logs.Analytics { .init(contract: contract) }
}
