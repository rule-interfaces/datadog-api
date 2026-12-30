public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_14
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Reporting.ScheduleStep {
    public struct Toggle: Sendable {
        package let contract: DatadogContracts.API
        package let scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Reporting.ScheduleStep {
    public var toggle: Datadog.Path.V2.Reporting.ScheduleStep.Toggle { .init(contract: contract, scheduleUuid: scheduleUuid) }
}

extension Datadog.Path.V2.Reporting.ScheduleStep.Toggle {
    public func update(data: Datadog.ReportScheduleToggleRequestData) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse {
        try await self.contract.v2.reporting.schedule.toggle.update(scheduleUuid: self.scheduleUuid, DatadogContracts17.V2.Reporting.Schedule.Toggle.Request.Update(data: data))
    }
}
