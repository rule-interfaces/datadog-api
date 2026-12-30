public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connection: Connection.Interface, Sendable {
        public protocol Interface {
            func create(entity: String, _ request: DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Create) async throws(Datadog.Failure)
            func update(entity: String, _ request: DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Update) async throws(Datadog.Failure)
            func delete(entity: String, id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics"
        \.entity
        "mapping/connection"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Create.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/product-analytics"
        \.entity
        "mapping/connection"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Update.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/product-analytics"
        \.entity
        "mapping/connection"
        \.id
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection {
    public enum Request {}
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateConnectionRequestData?

        public init(data: Datadog.CreateConnectionRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateConnectionRequestData?

        public init(data: Datadog.UpdateConnectionRequestData? = nil) {
            self.data = data
        }
    }
}
