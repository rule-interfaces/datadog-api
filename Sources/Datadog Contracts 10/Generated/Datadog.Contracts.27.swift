public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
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
    public struct Statuses: Statuses.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.Statuses.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentStatusesResponse
            func create(
                _ query: DatadogContracts10.V2.Incidents.Config.Statuses.Request.CreateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.Statuses.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse
            func get(
                statusId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.Statuses.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse
            func update(
                statusId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.Statuses.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.Statuses.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentStatusResponse
            func delete(statusId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Statuses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/statuses"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Statuses.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/statuses"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Statuses.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Statuses.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/statuses"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Statuses.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/statuses"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Statuses.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Statuses.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/statuses"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[incident-type]")
        public var filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[enabled]")
        public var filterEnabled: Bool?
        @Named("filter[with_archived]")
        public var filterWithArchived: Bool?
        public var include: String?

        public init(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, filterEnabled: Bool? = nil, filterWithArchived: Bool? = nil, include: String? = nil) {
            self.filterIncidentType = filterIncidentType
            self.filterEnabled = filterEnabled
            self.filterWithArchived = filterWithArchived
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentStatusDataRequest

        public init(data: Datadog.IncidentStatusDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentStatusPatchDataRequest

        public init(data: Datadog.IncidentStatusPatchDataRequest) {
            self.data = data
        }
    }
}
