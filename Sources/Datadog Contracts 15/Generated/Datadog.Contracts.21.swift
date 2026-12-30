import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DowntimeMatches: DowntimeMatches.Interface, Sendable {
        public protocol Interface {
            func list(monitorId: Int64, _ query: DatadogContracts15.V2.Monitor.DowntimeMatches.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MonitorDowntimeMatchResponse
        }
    }
}

extension DatadogContracts15.V2.Monitor.DowntimeMatches: HTTP.Interface {}

extension DatadogContracts15.V2.Monitor.DowntimeMatches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/monitor/notification_rule/{}", "api/v2/monitor/policy/{}", "api/v2/monitor/template/{}")
        "api/v2/monitor"
        \.monitorId
        "downtime_matches"
        HTTP.Query.form(DatadogContracts15.V2.Monitor.DowntimeMatches.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.Monitor.DowntimeMatches {
    public enum Request {}
}

extension DatadogContracts15.V2.Monitor.DowntimeMatches.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}
