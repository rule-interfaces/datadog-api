import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var connections: DatadogContracts20.V2.Team.Connections { get }
            var sync: DatadogContracts20.V2.Team.Sync { get }
            var links: DatadogContracts20.V2.Team.Links { get }
            var members: DatadogContracts20.V2.Team.Members { get }
            var memberships: DatadogContracts20.V2.Team.Memberships { get }
            var notificationRules: DatadogContracts20.V2.Team.NotificationRules { get }
            var permissionSettings: DatadogContracts20.V2.Team.PermissionSettings { get }
            var memberTeams: DatadogContracts20.V2.Team.MemberTeams { get }
            func list(_ query: DatadogContracts20.V2.Team.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamsResponse
            func create(_ request: DatadogContracts20.V2.Team.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamResponse
            func get(teamId: String) async throws(Datadog.Failure) -> Datadog.TeamResponse
            func update(teamId: String, _ request: DatadogContracts20.V2.Team.Request.Update) async throws(Datadog.Failure) -> Datadog.TeamResponse
            func delete(teamId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Team: HTTP.Interface {}

extension DatadogContracts20.V2.Team.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        HTTP.Query.form(DatadogContracts20.V2.Team.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Team.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team"
        HTTP.Body.json(DatadogContracts20.V2.Team.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Team.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/team/connections", "api/v2/team/sync")
        "api/v2/team"
        \.teamId
    }
}

extension DatadogContracts20.V2.Team.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/team"
        \.teamId
        HTTP.Body.json(DatadogContracts20.V2.Team.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Team.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/team/connections")
        "api/v2/team"
        \.teamId
    }
}

extension DatadogContracts20.V2.Team {
    public enum Request {}
}

extension DatadogContracts20.V2.Team.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?
        public var include: [DatadogContracts20.V2.Team.Request.ListQuery.Include]?
        @Named("filter[keyword]")
        public var filterKeyword: String?
        @Named("filter[me]")
        public var filterMe: Bool?
        @Named("fields[team]")
        public var fieldsTeam: Datadog.Joined<DatadogContracts20.V2.Team.Request.ListQuery.FieldsTeam>?

        public init(
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            sort: String? = nil,
            include: [DatadogContracts20.V2.Team.Request.ListQuery.Include]? = nil,
            filterKeyword: String? = nil,
            filterMe: Bool? = nil,
            fieldsTeam: Datadog.Joined<DatadogContracts20.V2.Team.Request.ListQuery.FieldsTeam>? = nil
        ) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
            self.include = include
            self.filterKeyword = filterKeyword
            self.filterMe = filterMe
            self.fieldsTeam = fieldsTeam
        }
    }
}

extension DatadogContracts20.V2.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamCreate

        public init(data: Datadog.TeamCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamUpdate

        public init(data: Datadog.TeamUpdate) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Team.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts20.V2.Team.Request.ListQuery.FieldsTeam {
    public var description: String { rawValue }
}

extension DatadogContracts20.V2.Team.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case teamLinks = "team_links"
        case userTeamPermissions = "user_team_permissions"
    }
}

extension DatadogContracts20.V2.Team.Request.ListQuery {
    public enum FieldsTeam: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case id
        case name
        case handle
        case summary
        case description
        case avatar
        case banner
        case visibleModules = "visible_modules"
        case hiddenModules = "hidden_modules"
        case createdAt = "created_at"
        case modifiedAt = "modified_at"
        case userCount = "user_count"
        case linkCount = "link_count"
        case teamLinks = "team_links"
        case userTeamPermissions = "user_team_permissions"
        case isManaged = "is_managed"
        case provisionedBy = "provisioned_by"
    }
}
