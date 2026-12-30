public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_24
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserDefinedRoles: UserDefinedRoles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRolesResponse
            func create(
                _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.CreateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse
            func get(
                roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse
            func update(
                roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse
            func delete(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/user-defined-roles"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/user-defined-roles"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/user-defined-roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/user-defined-roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/user-defined-roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[incident-type]")
        public var filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var include: String?

        public init(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, include: String? = nil) {
            self.filterIncidentType = filterIncidentType
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentUserDefinedRoleDataRequest

        public init(data: Datadog.IncidentUserDefinedRoleDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentUserDefinedRolePatchDataRequest

        public init(data: Datadog.IncidentUserDefinedRolePatchDataRequest) {
            self.data = data
        }
    }
}
