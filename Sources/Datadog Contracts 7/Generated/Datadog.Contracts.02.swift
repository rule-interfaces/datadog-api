public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CurrentUser: CurrentUser.Interface, Sendable {
        public protocol Interface {
            var applicationKeys: DatadogContracts7.V2.CurrentUser.ApplicationKeys { get }
            func get() async throws(Datadog.Failure) -> Datadog.UserResponse
            func update(_ request: DatadogContracts7.V2.CurrentUser.Request.Update) async throws(Datadog.Failure) -> Datadog.UserResponse
        }
    }
}

extension DatadogContracts7.V2.CurrentUser: HTTP.Interface {}

extension DatadogContracts7.V2.CurrentUser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/current_user"
    }
}

extension DatadogContracts7.V2.CurrentUser.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/current_user"
        HTTP.Body.json(DatadogContracts7.V2.CurrentUser.Request.Update.self)
    }
}

extension DatadogContracts7.V2.CurrentUser {
    public enum Request {}
}

extension DatadogContracts7.V2.CurrentUser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserUpdateData

        public init(data: Datadog.UserUpdateData) {
            self.data = data
        }
    }
}
