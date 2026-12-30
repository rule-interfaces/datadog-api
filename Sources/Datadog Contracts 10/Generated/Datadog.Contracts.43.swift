public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_12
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

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Impacts: Impacts.Interface, Sendable {
        public protocol Interface {
            func list(incidentId: String, _ query: DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentImpactsResponse
            func create(
                incidentId: String,
                _ query: DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery,
                _ request: DatadogContracts10.V2.Incidents.Impacts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentImpactResponse
            func update(
                incidentId: String,
                impactId: String,
                _ query: DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Impacts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentImpactResponse
            func delete(incidentId: String, impactId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Impacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "impacts"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "impacts"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Impacts.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        "impacts"
        \.impactId
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Impacts.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
        "impacts"
        \.impactId
    }
}

extension DatadogContracts10.V2.Incidents.Impacts {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Impacts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImpactCreateData

        public init(data: Datadog.IncidentImpactCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImpactPatchData

        public init(data: Datadog.IncidentImpactPatchData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case incident
        case createdByUser = "created_by_user"
        case lastModifiedByUser = "last_modified_by_user"
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.CreateQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case incident
        case createdByUser = "created_by_user"
        case lastModifiedByUser = "last_modified_by_user"
    }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Impacts.Request.UpdateQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case incident
        case createdByUser = "created_by_user"
        case lastModifiedByUser = "last_modified_by_user"
    }
}
