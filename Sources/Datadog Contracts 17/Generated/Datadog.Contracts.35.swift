public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts17.V2.Reporting.Schedule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts17.V2.Reporting.Schedule.List.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.ReportScheduleListResponse
        }
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.List: HTTP.Interface {}

extension DatadogContracts17.V2.Reporting.Schedule.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reporting/schedule/list"
        HTTP.Query.form(DatadogContracts17.V2.Reporting.Schedule.List.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts17.V2.Reporting.Schedule.List {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.Reporting.Schedule.List.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("filter[title]")
        public var filterTitle: String?
        @Named("filter[author_uuid]")
        public var filterAuthorUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[recipients]")
        public var filterRecipients: String?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil, filterTitle: String? = nil, filterAuthorUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, filterRecipients: String? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.filterTitle = filterTitle
            self.filterAuthorUuid = filterAuthorUuid
            self.filterRecipients = filterRecipients
        }
    }
}
