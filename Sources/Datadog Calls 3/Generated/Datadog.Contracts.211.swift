public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Signals {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals {
    public var bulk: Datadog.Path.V2.SecurityMonitoring.Signals.Bulk { .init(contract: contract) }
}
