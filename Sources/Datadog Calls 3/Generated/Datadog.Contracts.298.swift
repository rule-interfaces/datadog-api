public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_19
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Reporting {
    public struct ScheduleStep: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Reporting {
    public func schedule(_ scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Reporting.ScheduleStep { .init(contract: contract, scheduleUuid: scheduleUuid) }
}

extension Datadog.Path.V2.Reporting.ScheduleStep {
    public func get() async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse { try await self.contract.v2.reporting.schedule.get(scheduleUuid: self.scheduleUuid) }

    public func update(data: Datadog.ReportSchedulePatchRequestData) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse {
        try await self.contract.v2.reporting.schedule.update(scheduleUuid: self.scheduleUuid, DatadogContracts17.V2.Reporting.Schedule.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse { try await self.contract.v2.reporting.schedule.delete(scheduleUuid: self.scheduleUuid) }
}
