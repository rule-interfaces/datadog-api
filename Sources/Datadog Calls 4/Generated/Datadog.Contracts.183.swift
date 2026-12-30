public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var events: Datadog.Path.V2.SecurityMonitoring.Events { .init(contract: contract) }
}
