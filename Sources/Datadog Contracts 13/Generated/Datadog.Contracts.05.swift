import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: DatadogContracts13.V2.Team.Memberships.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.UserTeamsResponse
            func create(teamId: String, _ request: DatadogContracts13.V2.Team.Memberships.Request.Create) async throws(Datadog.Failure) -> Datadog.UserTeamResponse
            func update(teamId: String, userId: String, _ request: DatadogContracts13.V2.Team.Memberships.Request.Update) async throws(Datadog.Failure) -> Datadog.UserTeamResponse
            func delete(teamId: String, userId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Team.Memberships: HTTP.Interface {}

extension DatadogContracts13.V2.Team.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "memberships"
        HTTP.Query.form(DatadogContracts13.V2.Team.Memberships.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Team.Memberships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team"
        \.teamId
        "memberships"
        HTTP.Body.json(DatadogContracts13.V2.Team.Memberships.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Team.Memberships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/team"
        \.teamId
        "memberships"
        \.userId
        HTTP.Body.json(DatadogContracts13.V2.Team.Memberships.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Team.Memberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team"
        \.teamId
        "memberships"
        \.userId
    }
}

extension DatadogContracts13.V2.Team.Memberships {
    public enum Request {}
}

extension DatadogContracts13.V2.Team.Memberships.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        @Named("filter[keyword]")
        public var filterKeyword: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterKeyword: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filterKeyword = filterKeyword
        }
    }
}

extension DatadogContracts13.V2.Team.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserTeamCreate

        public init(data: Datadog.UserTeamCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Team.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserTeamUpdate

        public init(data: Datadog.UserTeamUpdate) {
            self.data = data
        }
    }
}
