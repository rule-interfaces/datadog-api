public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_23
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

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            var orgSettings: DatadogContracts10.V2.Incidents.Config.Types.OrgSettings { get }
            func list(_ query: DatadogContracts10.V2.Incidents.Config.Types.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentTypeListResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Config.Types.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse
            func get(incidentTypeId: String) async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse
            func update(incidentTypeId: String, _ request: DatadogContracts10.V2.Incidents.Config.Types.Request.Update) async throws(Datadog.Failure) -> Datadog.IncidentTypeResponse
            func delete(incidentTypeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/types"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Types.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/types"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Types.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/incidents/config/types/org-settings")
        "api/v2/incidents/config/types"
        \.incidentTypeId
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/types"
        \.incidentTypeId
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Types.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/types"
        \.incidentTypeId
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Types.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDeleted: Bool?

        public init(includeDeleted: Bool? = nil) {
            self.includeDeleted = includeDeleted
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTypeCreateData

        public init(data: Datadog.IncidentTypeCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTypePatchData

        public init(data: Datadog.IncidentTypePatchData) {
            self.data = data
        }
    }
}
