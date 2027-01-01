public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Recover {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Rum.Recover.Sessions.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMArchiveSessionsResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Recover.Sessions: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Recover.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/recover/sessions"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Recover.Sessions.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Recover.Sessions {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Recover.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMArchiveSessionsSearchData

        public init(data: Datadog.RUMArchiveSessionsSearchData) {
            self.data = data
        }
    }
}
