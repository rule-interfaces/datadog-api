public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKey: ApiKey.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ApiKeyListResponse
            func create(_ request: DatadogContracts13.V1.ApiKey.Request.Create) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse
            func get(key: String) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse
            func update(key: String, _ request: DatadogContracts13.V1.ApiKey.Request.Update) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse
            func delete(key: String) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse
        }
    }
}

extension DatadogContracts13.V1.ApiKey: HTTP.Interface {}

extension DatadogContracts13.V1.ApiKey.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api_key"
    }
}

extension DatadogContracts13.V1.ApiKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/api_key"
        HTTP.Body.json(DatadogContracts13.V1.ApiKey.Request.Create.self)
    }
}

extension DatadogContracts13.V1.ApiKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api_key"
        \.key
    }
}

extension DatadogContracts13.V1.ApiKey.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/api_key"
        \.key
        HTTP.Body.json(DatadogContracts13.V1.ApiKey.Request.Update.self)
    }
}

extension DatadogContracts13.V1.ApiKey.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/api_key"
        \.key
    }
}

extension DatadogContracts13.V1.ApiKey {
    public enum Request {}
}

extension DatadogContracts13.V1.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var createdBy: String?
        public var key: String?
        public var name: String?

        public init(created: String? = nil, createdBy: String? = nil, key: String? = nil, name: String? = nil) {
            self.created = created
            self.createdBy = createdBy
            self.key = key
            self.name = name
        }
    }
}

extension DatadogContracts13.V1.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var createdBy: String?
        public var key: String?
        public var name: String?

        public init(created: String? = nil, createdBy: String? = nil, key: String? = nil, name: String? = nil) {
            self.created = created
            self.createdBy = createdBy
            self.key = key
            self.name = name
        }
    }
}
