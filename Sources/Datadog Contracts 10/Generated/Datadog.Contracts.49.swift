public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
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

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responders: Responders.Interface, Sendable {
        public protocol Interface {
            func list(incidentId: String, _ query: DatadogContracts10.V2.Incidents.Responders.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentRespondersResponse
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Responders.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentResponderResponse
            func get(incidentId: String, responderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.IncidentResponderResponse
            func delete(incidentId: String, responderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Responders: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Responders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "responders"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Responders.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Responders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "responders"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Responders.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Responders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "responders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Responders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
        "responders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Responders {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Responders.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Responders.Request.ListQuery.Include>?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Responders.Request.ListQuery.Include>? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil) {
            self.include = include
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Incidents.Responders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentResponderDataRequest

        public init(data: Datadog.IncidentResponderDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Responders.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Responders.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case users
        case roleAssignments = "role_assignments"
    }
}
