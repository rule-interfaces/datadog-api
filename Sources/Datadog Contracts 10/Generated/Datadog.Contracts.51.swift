import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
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

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Incidents: Incidents.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts10.V2.Incidents.Config { get }
            var `import`: DatadogContracts10.V2.Incidents.Import { get }
            var search: DatadogContracts10.V2.Incidents.Search { get }
            var ai: DatadogContracts10.V2.Incidents.Ai { get }
            var attachments: DatadogContracts10.V2.Incidents.Attachments { get }
            var casesValue: DatadogContracts10.V2.Incidents.CasesValue { get }
            var configurations: DatadogContracts10.V2.Incidents.Configurations { get }
            var impacts: DatadogContracts10.V2.Incidents.Impacts { get }
            var pages: DatadogContracts10.V2.Incidents.Pages { get }
            var relationships: DatadogContracts10.V2.Incidents.Relationships { get }
            var responders: DatadogContracts10.V2.Incidents.Responders { get }
            var timestampOverrides: DatadogContracts10.V2.Incidents.TimestampOverrides { get }
            func list(_ query: DatadogContracts10.V2.Incidents.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentsResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentResponse
            func get(incidentId: String, _ query: DatadogContracts10.V2.Incidents.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IncidentResponse
            func update(
                incidentId: String,
                _ query: DatadogContracts10.V2.Incidents.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentResponse
            func delete(incidentId: String) async throws(Datadog.Failure)
            func page(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Request.Page) async throws(Datadog.Failure) -> Datadog.IncidentPageUUIDResponse
            func servicenowRecords(
                incidentId: String,
                _ request: DatadogContracts10.V2.Incidents.Request.ServicenowRecords
            ) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/incidents/search")
        "api/v2/incidents"
        \.incidentId
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
    }
}

extension DatadogContracts10.V2.Incidents.Page: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "page"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Request.Page.self)
    }
}

extension DatadogContracts10.V2.Incidents.ServicenowRecords: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "servicenow-records"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Request.ServicenowRecords.self)
    }
}

extension DatadogContracts10.V2.Incidents {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.ListQuery.Include>?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.ListQuery.Include>? = nil, pageSize: Int64? = nil, pageOffset: Int64? = nil) {
            self.include = include
            self.pageSize = pageSize
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentCreateData

        public init(data: Datadog.IncidentCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.GetQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.GetQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.UpdateQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts10.V2.Incidents.Request.UpdateQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentUpdateData

        public init(data: Datadog.IncidentUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentCreateOnCallPageDataRequest

        public init(data: Datadog.IncidentCreateOnCallPageDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServicenowRecords: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentServiceNowRecordDataRequest

        public init(data: Datadog.IncidentServiceNowRecordDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case users
        case attachments
    }
}

extension DatadogContracts10.V2.Incidents.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case users
        case attachments
    }
}

extension DatadogContracts10.V2.Incidents.Request.UpdateQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Request.UpdateQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case users
        case attachments
    }
}
