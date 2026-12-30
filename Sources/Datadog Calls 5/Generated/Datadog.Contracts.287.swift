public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.MonitorStep {
    public struct DowntimeMatches: Sendable {
        package let contract: DatadogContracts.API
        package let monitorId: Int64
    }
}

extension Datadog.Path.V2.MonitorStep {
    public var downtimeMatches: Datadog.Path.V2.MonitorStep.DowntimeMatches { .init(contract: contract, monitorId: monitorId) }
}

extension Datadog.Path.V2.MonitorStep.DowntimeMatches {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MonitorDowntimeMatchResponse {
        try await self.contract.v2.monitor.downtimeMatches.list(
            monitorId: self.monitorId,
            DatadogContracts15.V2.Monitor.DowntimeMatches.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit)
        )
    }
}
