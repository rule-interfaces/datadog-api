import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_5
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
    public struct MemberTeams: MemberTeams.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamsResponse
            func create(teamId: String, _ request: DatadogContracts13.V2.Team.MemberTeams.Request.Create) async throws(Datadog.Failure)
            func delete(teamId: String, memberTeamId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Team.MemberTeams: HTTP.Interface {}

extension DatadogContracts13.V2.Team.MemberTeams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "member_teams"
        HTTP.Query.form(DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Team.MemberTeams.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team"
        \.teamId
        "member_teams"
        HTTP.Body.json(DatadogContracts13.V2.Team.MemberTeams.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Team.MemberTeams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team"
        \.teamId
        "member_teams"
        \.memberTeamId
    }
}

extension DatadogContracts13.V2.Team.MemberTeams {
    public enum Request {}
}

extension DatadogContracts13.V2.Team.MemberTeams.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("fields[team]")
        public var fieldsTeam: Datadog.Joined<DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery.FieldsTeam>?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, fieldsTeam: Datadog.Joined<DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery.FieldsTeam>? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.fieldsTeam = fieldsTeam
        }
    }
}

extension DatadogContracts13.V2.Team.MemberTeams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MemberTeam

        public init(data: Datadog.MemberTeam) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery.FieldsTeam {
    public var description: String { rawValue }
}

extension DatadogContracts13.V2.Team.MemberTeams.Request.ListQuery {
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
