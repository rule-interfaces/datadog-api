import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_14

extension Datadog.Path.V2.DataObservability {
    public struct Monitor: Sendable {
        package let contract: DatadogContracts.API
        package let monitorId: Int64
    }
}

extension Datadog.Path.V2.DataObservability {
    public func monitor(_ monitorId: Int64) -> Datadog.Path.V2.DataObservability.Monitor { .init(contract: contract, monitorId: monitorId) }
}

extension Datadog.Path.V2.DataObservability.Monitor {
    public func run() async throws(Datadog.Failure) -> Datadog.RunDataObservabilityMonitorResponse { try await self.contract.v2.dataObservability.monitors.run(monitorId: self.monitorId) }
}
