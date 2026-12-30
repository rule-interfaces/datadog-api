public import Coder
public import Datadog_Types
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

extension DatadogContracts10.V2.Incidents.Config.Global {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IncidentHandles: IncidentHandles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentHandlesResponse
            func create(
                _ query: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.CreateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentHandleResponse
            func replace(
                _ query: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ReplaceQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.IncidentHandleResponse
            func delete(incidentHandleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/global/incident-handles"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/global/incident-handles"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/incidents/config/global/incident-handles"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/global/incident-handles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentHandleDataRequest

        public init(data: Datadog.IncidentHandleDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.IncidentHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentHandleDataRequest

        public init(data: Datadog.IncidentHandleDataRequest) {
            self.data = data
        }
    }
}
