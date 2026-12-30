public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.OnCall.Schedule {
    public struct Override: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleId: String
        package let overrideId: String
    }
}

extension Datadog.Path.V2.OnCall.Schedule {
    public func override(_ overrideId: String) -> Datadog.Path.V2.OnCall.Schedule.Override { .init(contract: contract, scheduleId: scheduleId, overrideId: overrideId) }
}

extension Datadog.Path.V2.OnCall.Schedule.Override {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.onCall.schedules.overrides.delete(scheduleId: self.scheduleId, overrideId: self.overrideId) }
}
