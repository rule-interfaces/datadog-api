public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct SignalGrouping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var signalGrouping: Datadog.Path.V2.SecurityMonitoring.SignalGrouping { .init(contract: contract) }
}
