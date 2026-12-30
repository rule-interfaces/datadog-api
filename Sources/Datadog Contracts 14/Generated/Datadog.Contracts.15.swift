import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_23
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

extension DatadogContracts14.V2.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RestrictionQueries: RestrictionQueries.Interface, Sendable {
        public protocol Interface {
            var role: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Role { get }
            var user: DatadogContracts14.V2.Logs.Config.RestrictionQueries.User { get }
            var roles: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Roles { get }
            func list(_ query: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RestrictionQueryListResponse
            func create(_ request: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Create) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse
            func get(restrictionQueryId: String) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithRelationshipsResponse
            func replace(
                restrictionQueryId: String,
                _ request: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse
            func update(
                restrictionQueryId: String,
                _ request: DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RestrictionQueryWithoutRelationshipsResponse
            func delete(restrictionQueryId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/restriction_queries"
        HTTP.Query.form(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/restriction_queries"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/restriction_queries"
        \.restrictionQueryId
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request {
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

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionQueryCreateData?

        public init(data: Datadog.RestrictionQueryCreateData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionQueryUpdateData?

        public init(data: Datadog.RestrictionQueryUpdateData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionQueryUpdateData?

        public init(data: Datadog.RestrictionQueryUpdateData? = nil) {
            self.data = data
        }
    }
}
