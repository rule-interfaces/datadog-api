public import Coder
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_23
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts17.V2.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts17.V2.Reporting.Schedule.List { get }
            var toggle: DatadogContracts17.V2.Reporting.Schedule.Toggle { get }
            func create(_ request: DatadogContracts17.V2.Reporting.Schedule.Request.Create) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse
            func get(resourceType: String, resourceId: String) async throws(Datadog.Failure) -> Datadog.ReportScheduleListResponse
            func get(scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse
            func update(
                scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts17.V2.Reporting.Schedule.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse
            func delete(scheduleUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ReportScheduleResponse
        }
    }
}

extension DatadogContracts17.V2.Reporting.Schedule: HTTP.Interface {}

extension DatadogContracts17.V2.Reporting.Schedule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reporting/schedule"
        HTTP.Body.json(DatadogContracts17.V2.Reporting.Schedule.Request.Create.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.GetResourceType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reporting/schedule"
        \.resourceType
        \.resourceId
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.GetScheduleUuid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/reporting/schedule/list")
        "api/v2/reporting/schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/reporting/schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts17.V2.Reporting.Schedule.Request.Update.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/reporting/schedule"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule {
    public enum Request {}
}

extension DatadogContracts17.V2.Reporting.Schedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ReportScheduleCreateRequestData

        public init(data: Datadog.ReportScheduleCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ReportSchedulePatchRequestData

        public init(data: Datadog.ReportSchedulePatchRequestData) {
            self.data = data
        }
    }
}
