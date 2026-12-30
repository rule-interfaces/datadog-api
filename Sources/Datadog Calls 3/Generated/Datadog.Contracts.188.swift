public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_23

extension Datadog.Path.V2.OnCall.Schedule {
    public struct OnCall: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleId: String
    }
}

extension Datadog.Path.V2.OnCall.Schedule {
    public var onCall: Datadog.Path.V2.OnCall.Schedule.OnCall { .init(contract: contract, scheduleId: scheduleId) }
}

extension Datadog.Path.V2.OnCall.Schedule.OnCall {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(include: String? = nil, filterAtTs: String? = nil) async throws(Datadog.Failure) -> Datadog.Shift {
        try await self.contract.v2.onCall.schedules.onCall.get(scheduleId: self.scheduleId, DatadogContracts15.V2.OnCall.Schedules.OnCall.Request.GetQuery(include: include, filterAtTs: filterAtTs))
    }
}
