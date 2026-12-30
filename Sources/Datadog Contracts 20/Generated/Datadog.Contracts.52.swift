import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: DatadogContracts20.V2.Team.Members.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamHierarchyMembersResponse
        }
    }
}

extension DatadogContracts20.V2.Team.Members: HTTP.Interface {}

extension DatadogContracts20.V2.Team.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "members"
        HTTP.Query.form(DatadogContracts20.V2.Team.Members.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Team.Members {
    public enum Request {}
}

extension DatadogContracts20.V2.Team.Members.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[is_direct_only]")
        public var filterIsDirectOnly: Bool?
        @Named("filter[include_service_accounts]")
        public var filterIncludeServiceAccounts: Bool?
        @Named("filter[keyword]")
        public var filterKeyword: String?
        public var include: String?
        public var sort: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(
            filterIsDirectOnly: Bool? = nil,
            filterIncludeServiceAccounts: Bool? = nil,
            filterKeyword: String? = nil,
            include: String? = nil,
            sort: String? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.filterIsDirectOnly = filterIsDirectOnly
            self.filterIncludeServiceAccounts = filterIncludeServiceAccounts
            self.filterKeyword = filterKeyword
            self.include = include
            self.sort = sort
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}
