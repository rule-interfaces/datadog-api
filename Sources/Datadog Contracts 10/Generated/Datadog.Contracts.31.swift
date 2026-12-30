import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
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

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserDefinedFields: UserDefinedFields.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldListResponse
            func create(
                _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.CreateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse
            func get(fieldId: String, _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse
            func update(
                fieldId: String,
                _ query: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse
            func delete(fieldId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/user-defined-fields"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/user-defined-fields"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/user-defined-fields"
        \.fieldId
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/user-defined-fields"
        \.fieldId
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/user-defined-fields"
        \.fieldId
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("include-deleted")
        public var includeDeleted: Bool?
        @Named("filter[incident-type]")
        public var filterIncidentType: String?
        public var include: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, includeDeleted: Bool? = nil, filterIncidentType: String? = nil, include: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.includeDeleted = includeDeleted
            self.filterIncidentType = filterIncidentType
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentUserDefinedFieldCreateData

        public init(data: Datadog.IncidentUserDefinedFieldCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentUserDefinedFieldUpdateData

        public init(data: Datadog.IncidentUserDefinedFieldUpdateData) {
            self.data = data
        }
    }
}
