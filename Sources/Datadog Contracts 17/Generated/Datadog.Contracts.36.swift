public import Coder
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_23
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts17.V2.Reporting.Schedule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Toggle: Toggle.Interface, Sendable {
        public protocol Interface {
            func update(
                scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts17.V2.Reporting.Schedule.Toggle.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse
        }
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.Toggle: HTTP.Interface {}

extension DatadogContracts17.V2.Reporting.Schedule.Toggle.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/reporting/schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "toggle"
        HTTP.Body.json(DatadogContracts17.V2.Reporting.Schedule.Toggle.Request.Update.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.Toggle {
    public enum Request {}
}

extension DatadogContracts17.V2.Reporting.Schedule.Toggle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ReportScheduleToggleRequestData

        public init(data: Datadog.ReportScheduleToggleRequestData) {
            self.data = data
        }
    }
}
