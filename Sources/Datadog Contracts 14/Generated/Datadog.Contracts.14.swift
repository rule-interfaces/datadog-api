import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_6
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

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(
                restrictionQueryId: String,
                _ query: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.RestrictionQueryRolesResponse
            func create(restrictionQueryId: String, _ request: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Create) async throws(Datadog.Failure)
            func delete(restrictionQueryId: String, _ request: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/logs/config/restriction_queries/role/{}", "api/v2/logs/config/restriction_queries/user/{}")
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
        "roles"
        HTTP.Query.form(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
        "roles"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
        "roles"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request.Delete.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToRoleData?

        public init(data: Datadog.RelationshipToRoleData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToRoleData?

        public init(data: Datadog.RelationshipToRoleData? = nil) {
            self.data = data
        }
    }
}
