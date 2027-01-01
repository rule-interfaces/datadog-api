import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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
    public struct RemediationGroups: RemediationGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SearchRemediationGroupsResponse
            func get(remediationGroupId: String) async throws(Datadog.Failure) -> Datadog.GetRemediationGroupResponse
        }
    }
}

extension DatadogContracts10.V2.Security.RemediationGroups: HTTP.Interface {}

extension DatadogContracts10.V2.Security.RemediationGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/remediation_groups"
        HTTP.Query.form(DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.RemediationGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/remediation_groups"
        \.remediationGroupId
    }
}

extension DatadogContracts10.V2.Security.RemediationGroups {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.RemediationGroups.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[finding_type]")
        public var filterFindingType: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterFindingType]?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[status]")
        public var filterStatus: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterStatus]?
        @Named("filter[assignee_id]")
        public var filterAssigneeId: [String]?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var include: String?

        public init(
            filterFindingType: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterFindingType]? = nil,
            filterQuery: String? = nil,
            filterStatus: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterStatus]? = nil,
            filterAssigneeId: [String]? = nil,
            sort: String? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            include: String? = nil
        ) {
            self.filterFindingType = filterFindingType
            self.filterQuery = filterQuery
            self.filterStatus = filterStatus
            self.filterAssigneeId = filterAssigneeId
            self.sort = sort
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterFindingType {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery {
    public enum FilterFindingType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case libraryVulnerability = "library_vulnerability"
        case hostAndContainerVulnerability = "host_and_container_vulnerability"
    }
}

extension DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case triage
        case open
        case inProgress = "in_progress"
        case closed
    }
}
