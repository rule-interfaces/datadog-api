public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_20
public import Datadog_Types_23
public import IETF_RFC_3339

extension Datadog.Path.V2.OnCall.Schedule {
    public struct Overrides: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleId: String
    }
}

extension Datadog.Path.V2.OnCall.Schedule {
    public var overrides: Datadog.Path.V2.OnCall.Schedule.Overrides { .init(contract: contract, scheduleId: scheduleId) }
}

extension Datadog.Path.V2.OnCall.Schedule.Overrides {
    public func list(
        filterStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        filterEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        include: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.Overrides {
        try await self.contract.v2.onCall.schedules.overrides.list(
            scheduleId: self.scheduleId,
            DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.ListQuery(filterStart: filterStart, filterEnd: filterEnd, include: include, pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: [Datadog.CreateOverrideRequestData], include: String? = nil) async throws(Datadog.Failure) -> Datadog.OverrideCreateResponse {
        try await self.contract.v2.onCall.schedules.overrides.create(
            scheduleId: self.scheduleId,
            DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.CreateQuery(include: include),
            DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.Create(data: data)
        )
    }
}
