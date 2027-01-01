import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts1.V2.Agenthealth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts1.V2.Agenthealth.Issues.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AgentHealthIssuesResponse
            func get(issueId: String) async throws(Datadog.Failure) -> Datadog.AgentHealthIssueResponse
        }
    }
}

extension DatadogContracts1.V2.Agenthealth.Issues: HTTP.Interface {}

extension DatadogContracts1.V2.Agenthealth.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agenthealth/issues"
        HTTP.Query.form(DatadogContracts1.V2.Agenthealth.Issues.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.Agenthealth.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agenthealth/issues"
        \.issueId
    }
}

extension DatadogContracts1.V2.Agenthealth.Issues {
    public enum Request {}
}

extension DatadogContracts1.V2.Agenthealth.Issues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var countBy: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("filter[severity]")
        public var filterSeverity: String?
        @Named("filter[category]")
        public var filterCategory: String?
        @Named("filter[issue_type]")
        public var filterIssueType: String?
        @Named("filter[resource_kind]")
        public var filterResourceKind: String?
        @Named("filter[resource_id]")
        public var filterResourceId: String?

        public init(
            countBy: String? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil,
            filterSeverity: String? = nil,
            filterCategory: String? = nil,
            filterIssueType: String? = nil,
            filterResourceKind: String? = nil,
            filterResourceId: String? = nil
        ) {
            self.countBy = countBy
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.filterSeverity = filterSeverity
            self.filterCategory = filterCategory
            self.filterIssueType = filterIssueType
            self.filterResourceKind = filterResourceKind
            self.filterResourceId = filterResourceId
        }
    }
}
