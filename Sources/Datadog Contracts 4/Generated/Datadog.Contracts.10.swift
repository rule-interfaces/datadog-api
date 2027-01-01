public import Coder
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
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

extension DatadogContracts4.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessScopes: AccessScopes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts4.V2.Fleet.AccessScopes.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FleetAccessScopesResponse
            func create(_ request: DatadogContracts4.V2.Fleet.AccessScopes.Request.Create) async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Fleet.AccessScopes.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.FleetAccessScopeResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes: HTTP.Interface {}

extension DatadogContracts4.V2.Fleet.AccessScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/access_scopes"
        HTTP.Query.form(DatadogContracts4.V2.Fleet.AccessScopes.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/fleet/access_scopes"
        HTTP.Body.json(DatadogContracts4.V2.Fleet.AccessScopes.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/access_scopes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/fleet/access_scopes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts4.V2.Fleet.AccessScopes.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/fleet/access_scopes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes {
    public enum Request {}
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageNumber: Int64?
        public var pageSize: Int64?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetAccessScopeCreateData

        public init(data: Datadog.FleetAccessScopeCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Fleet.AccessScopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetAccessScopeUpdateData

        public init(data: Datadog.FleetAccessScopeUpdateData) {
            self.data = data
        }
    }
}
