import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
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

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthnMappings: AuthnMappings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts1.V2.AuthnMappings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AuthNMappingsResponse
            func create(_ request: DatadogContracts1.V2.AuthnMappings.Request.Create) async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse
            func get(authnMappingId: String) async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse
            func update(authnMappingId: String, _ request: DatadogContracts1.V2.AuthnMappings.Request.Update) async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse
            func delete(authnMappingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.AuthnMappings: HTTP.Interface {}

extension DatadogContracts1.V2.AuthnMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/authn_mappings"
        HTTP.Query.form(DatadogContracts1.V2.AuthnMappings.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.AuthnMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/authn_mappings"
        HTTP.Body.json(DatadogContracts1.V2.AuthnMappings.Request.Create.self)
    }
}

extension DatadogContracts1.V2.AuthnMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/authn_mappings"
        \.authnMappingId
    }
}

extension DatadogContracts1.V2.AuthnMappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/authn_mappings"
        \.authnMappingId
        HTTP.Body.json(DatadogContracts1.V2.AuthnMappings.Request.Update.self)
    }
}

extension DatadogContracts1.V2.AuthnMappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/authn_mappings"
        \.authnMappingId
    }
}

extension DatadogContracts1.V2.AuthnMappings {
    public enum Request {}
}

extension DatadogContracts1.V2.AuthnMappings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        public var resourceType: DatadogContracts1.V2.AuthnMappings.Request.ListQuery.ResourceType?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            filter: String? = nil,
            resourceType: DatadogContracts1.V2.AuthnMappings.Request.ListQuery.ResourceType? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.resourceType = resourceType
        }
    }
}

extension DatadogContracts1.V2.AuthnMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AuthNMappingCreateData

        public init(data: Datadog.AuthNMappingCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.AuthnMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AuthNMappingUpdateData

        public init(data: Datadog.AuthNMappingUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.AuthnMappings.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension DatadogContracts1.V2.AuthnMappings.Request.ListQuery {
    public enum ResourceType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case role
        case team
    }
}
