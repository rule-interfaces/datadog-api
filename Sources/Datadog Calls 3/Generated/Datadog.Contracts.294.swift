public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.Reporting {
    public struct Schedule: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Reporting {
    public var schedule: Datadog.Path.V2.Reporting.Schedule { .init(contract: contract) }
}

extension Datadog.Path.V2.Reporting.Schedule {
    public func create(data: Datadog.ReportScheduleCreateRequestData) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse {
        try await self.contract.v2.reporting.schedule.create(DatadogContracts17.V2.Reporting.Schedule.Request.Create(data: data))
    }
}
