public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall.Schedule {
    public struct Responders: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleId: String
    }
}

extension Datadog.Path.V2.OnCall.Schedule {
    public var responders: Datadog.Path.V2.OnCall.Schedule.Responders { .init(contract: contract, scheduleId: scheduleId) }
}

extension Datadog.Path.V2.OnCall.Schedule.Responders {
    public func get(include: String? = nil, filterPosition: String? = nil, filterAtTs: String? = nil) async throws(Datadog.Failure) -> Datadog.ScheduleOnCallResponders {
        try await self.contract.v2.onCall.schedules.responders.get(
            scheduleId: self.scheduleId,
            DatadogContracts15.V2.OnCall.Schedules.Responders.Request.GetQuery(include: include, filterPosition: filterPosition, filterAtTs: filterAtTs)
        )
    }
}
