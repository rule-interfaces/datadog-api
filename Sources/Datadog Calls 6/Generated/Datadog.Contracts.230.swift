public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_16

extension Datadog.Path.V1.MonitorStep {
    public struct Downtimes: Sendable {
        package let contract: DatadogContracts.API
        package let monitorId: Int64
    }
}

extension Datadog.Path.V1.MonitorStep {
    public var downtimes: Datadog.Path.V1.MonitorStep.Downtimes { .init(contract: contract, monitorId: monitorId) }
}

extension Datadog.Path.V1.MonitorStep.Downtimes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> [Datadog.Downtime] { try await self.contract.v1.monitor.downtimes.list(monitorId: self.monitorId) }
}
