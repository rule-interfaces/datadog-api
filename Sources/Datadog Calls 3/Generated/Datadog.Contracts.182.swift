public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct Schedules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OnCall {
    public var schedules: Datadog.Path.V2.OnCall.Schedules { .init(contract: contract) }
}

extension Datadog.Path.V2.OnCall.Schedules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil, include: String? = nil) async throws(Datadog.Failure) -> Datadog.Schedules {
        try await self.contract.v2.onCall.schedules.list(
            DatadogContracts15.V2.OnCall.Schedules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, filterQuery: filterQuery, include: include)
        )
    }

    public func create(data: Datadog.ScheduleCreateRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.Schedule {
        try await self.contract.v2.onCall.schedules.create(
            DatadogContracts15.V2.OnCall.Schedules.Request.CreateQuery(include: include),
            DatadogContracts15.V2.OnCall.Schedules.Request.Create(data: data)
        )
    }
}
