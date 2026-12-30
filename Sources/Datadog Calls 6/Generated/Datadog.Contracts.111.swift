public import Datadog_Calls_1

extension Datadog.Path.V1.Downtime {
    public struct Cancel: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Downtime {
    public var cancel: Datadog.Path.V1.Downtime.Cancel { .init(contract: contract) }
}
