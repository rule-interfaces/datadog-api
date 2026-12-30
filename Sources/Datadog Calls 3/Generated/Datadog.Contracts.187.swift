public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct Schedule: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleId: String
    }
}

extension Datadog.Path.V2.OnCall {
    public func schedule(_ scheduleId: String) -> Datadog.Path.V2.OnCall.Schedule { .init(contract: contract, scheduleId: scheduleId) }
}

extension Datadog.Path.V2.OnCall.Schedule {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.Schedule {
        try await self.contract.v2.onCall.schedules.get(scheduleId: self.scheduleId, DatadogContracts15.V2.OnCall.Schedules.Request.GetQuery(include: include))
    }

    public func replace(data: Datadog.ScheduleUpdateRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.Schedule {
        try await self.contract.v2.onCall.schedules.replace(
            scheduleId: self.scheduleId,
            DatadogContracts15.V2.OnCall.Schedules.Request.ReplaceQuery(include: include),
            DatadogContracts15.V2.OnCall.Schedules.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.onCall.schedules.delete(scheduleId: self.scheduleId) }
}
