import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts19.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Definitions: Definitions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts19.V2.Services.Definitions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionsListResponse
            func create(_ request: Datadog.ServiceDefinitionsCreateRequest) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionCreateResponse
            func get(serviceName: String, _ query: DatadogContracts19.V2.Services.Definitions.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionGetResponse
            func delete(serviceName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.Services.Definitions: HTTP.Interface {}

extension DatadogContracts19.V2.Services.Definitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/services/definitions"
        HTTP.Query.form(DatadogContracts19.V2.Services.Definitions.Request.ListQuery.self)
    }
}

extension DatadogContracts19.V2.Services.Definitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/services/definitions"
        HTTP.Body.json(Datadog.ServiceDefinitionsCreateRequest.self)
    }
}

extension DatadogContracts19.V2.Services.Definitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/services/definitions"
        \.serviceName
        HTTP.Query.form(DatadogContracts19.V2.Services.Definitions.Request.GetQuery.self)
    }
}

extension DatadogContracts19.V2.Services.Definitions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/services/definitions"
        \.serviceName
    }
}

extension DatadogContracts19.V2.Services.Definitions {
    public enum Request {}
}

extension DatadogContracts19.V2.Services.Definitions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.ListQuery.SchemaVersion?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.ListQuery.SchemaVersion? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.schemaVersion = schemaVersion
        }
    }
}

extension DatadogContracts19.V2.Services.Definitions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.GetQuery.SchemaVersion?

        public init(schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.GetQuery.SchemaVersion? = nil) {
            self.schemaVersion = schemaVersion
        }
    }
}

extension DatadogContracts19.V2.Services.Definitions.Request.ListQuery.SchemaVersion {
    public var description: String { rawValue }
}

extension DatadogContracts19.V2.Services.Definitions.Request.ListQuery {
    public enum SchemaVersion: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case v1
        case v2
        case v21 = "v2.1"
        case v22 = "v2.2"
    }
}

extension DatadogContracts19.V2.Services.Definitions.Request.GetQuery.SchemaVersion {
    public var description: String { rawValue }
}

extension DatadogContracts19.V2.Services.Definitions.Request.GetQuery {
    public enum SchemaVersion: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case v1
        case v2
        case v21 = "v2.1"
        case v22 = "v2.2"
    }
}
