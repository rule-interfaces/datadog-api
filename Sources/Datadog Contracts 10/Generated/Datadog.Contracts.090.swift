import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            var assignee: DatadogContracts10.V2.Security.Findings.Assignee { get }
            var automation: DatadogContracts10.V2.Security.Findings.Automation { get }
            var casesValue: DatadogContracts10.V2.Security.Findings.CasesValue { get }
            var jiraIssues: DatadogContracts10.V2.Security.Findings.JiraIssues { get }
            var linearIssues: DatadogContracts10.V2.Security.Findings.LinearIssues { get }
            var mute: DatadogContracts10.V2.Security.Findings.Mute { get }
            var notificationRules: DatadogContracts10.V2.Security.Findings.NotificationRules { get }
            var search: DatadogContracts10.V2.Security.Findings.Search { get }
            var servicenowTickets: DatadogContracts10.V2.Security.Findings.ServicenowTickets { get }
            var severity: DatadogContracts10.V2.Security.Findings.Severity { get }
            func list(_ query: DatadogContracts10.V2.Security.Findings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListSecurityFindingsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings"
        HTTP.Query.form(DatadogContracts10.V2.Security.Findings.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Findings {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var sort: String?

        public init(filterQuery: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil, sort: String? = nil) {
            self.filterQuery = filterQuery
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
            self.sort = sort
        }
    }
}
