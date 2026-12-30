public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct MonitorStep: Sendable {
        package let contract: DatadogContracts.API
        package let monitorId: Int64
    }
}

extension Datadog.Path.V2 {
    public func monitor(_ monitorId: Int64) -> Datadog.Path.V2.MonitorStep { .init(contract: contract, monitorId: monitorId) }
}
