public import Datadog_Types
public import Datadog_Types_15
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
    public struct ApplicationKey: ApplicationKey.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ApplicationKeyListResponse
            func create(_ request: DatadogContracts13.V1.ApplicationKey.Request.Create) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse
            func get(key: String) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse
            func update(key: String, _ request: DatadogContracts13.V1.ApplicationKey.Request.Update) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse
            func delete(key: String) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse
        }
    }
}

extension DatadogContracts13.V1.ApplicationKey: HTTP.Interface {}

extension DatadogContracts13.V1.ApplicationKey.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/application_key"
    }
}

extension DatadogContracts13.V1.ApplicationKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/application_key"
        HTTP.Body.json(DatadogContracts13.V1.ApplicationKey.Request.Create.self)
    }
}

extension DatadogContracts13.V1.ApplicationKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/application_key"
        \.key
    }
}

extension DatadogContracts13.V1.ApplicationKey.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/application_key"
        \.key
        HTTP.Body.json(DatadogContracts13.V1.ApplicationKey.Request.Update.self)
    }
}

extension DatadogContracts13.V1.ApplicationKey.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/application_key"
        \.key
    }
}

extension DatadogContracts13.V1.ApplicationKey {
    public enum Request {}
}

extension DatadogContracts13.V1.ApplicationKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hash: String?
        public var name: String?
        public var owner: String?

        public init(hash: String? = nil, name: String? = nil, owner: String? = nil) {
            self.hash = hash
            self.name = name
            self.owner = owner
        }
    }
}

extension DatadogContracts13.V1.ApplicationKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var hash: String?
        public var name: String?
        public var owner: String?

        public init(hash: String? = nil, name: String? = nil, owner: String? = nil) {
            self.hash = hash
            self.name = name
            self.owner = owner
        }
    }
}
