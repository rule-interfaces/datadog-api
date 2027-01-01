public import Datadog_Types
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            var byName: DatadogContracts10.V2.Rum.Operations.ByName { get }
            var search: DatadogContracts10.V2.Rum.Operations.Search { get }
            var strongLinks: DatadogContracts10.V2.Rum.Operations.StrongLinks { get }
            func create(_ request: DatadogContracts10.V2.Rum.Operations.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse
            func get(rumOperationId: String) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse
            func replace(rumOperationId: String, _ request: DatadogContracts10.V2.Rum.Operations.Request.Replace) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse
            func delete(rumOperationId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Rum.Operations: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Operations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/operations"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Operations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/rum/operations/search", "api/v2/rum/operations/strong_links")
        "api/v2/rum/operations"
        \.rumOperationId
    }
}

extension DatadogContracts10.V2.Rum.Operations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/operations"
        \.rumOperationId
        HTTP.Body.json(DatadogContracts10.V2.Rum.Operations.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Rum.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/operations"
        \.rumOperationId
    }
}

extension DatadogContracts10.V2.Rum.Operations {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationCreateRequestData

        public init(data: Datadog.RUMOperationCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Rum.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationUpdateRequestData

        public init(data: Datadog.RUMOperationUpdateRequestData) {
            self.data = data
        }
    }
}
