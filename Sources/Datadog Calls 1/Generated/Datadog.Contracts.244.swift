import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.DataObservability.Monitors.Run {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
        package let runId: String
    }
}

extension Datadog.Path.V2.DataObservability.Monitors.Run {
    public var status: Datadog.Path.V2.DataObservability.Monitors.Run.Status { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.DataObservability.Monitors.Run.Status {
    public func get() async throws(Datadog.Failure) -> Datadog.GetDataObservabilityMonitorRunStatusResponse {
        try await self.contract.v2.dataObservability.monitors.runs.status.get(runId: self.runId)
    }
}
