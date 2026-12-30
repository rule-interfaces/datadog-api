public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomDestinations: CustomDestinations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CustomDestinationsResponse
            func create(_ request: DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Create) async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse
            func get(customDestinationId: String) async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse
            func update(customDestinationId: String, _ request: DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Update) async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse
            func delete(customDestinationId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/custom-destinations"
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/custom-destinations"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/custom-destinations"
        \.customDestinationId
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/logs/config/custom-destinations"
        \.customDestinationId
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/custom-destinations"
        \.customDestinationId
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomDestinationCreateRequestDefinition?

        public init(data: Datadog.CustomDestinationCreateRequestDefinition? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.CustomDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomDestinationUpdateRequestDefinition?

        public init(data: Datadog.CustomDestinationUpdateRequestDefinition? = nil) {
            self.data = data
        }
    }
}
