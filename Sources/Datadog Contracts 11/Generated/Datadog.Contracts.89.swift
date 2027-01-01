public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            var accessTokens: DatadogContracts11.V2.ServiceAccounts.AccessTokens { get }
            var applicationKeys: DatadogContracts11.V2.ServiceAccounts.ApplicationKeys { get }
            func create(_ request: DatadogContracts11.V2.ServiceAccounts.Request.Create) async throws(Datadog.Failure) -> Datadog.UserResponse
        }
    }
}

extension DatadogContracts11.V2.ServiceAccounts: HTTP.Interface {}

extension DatadogContracts11.V2.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/service_accounts"
        HTTP.Body.json(DatadogContracts11.V2.ServiceAccounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.ServiceAccounts {
    public enum Request {}
}

extension DatadogContracts11.V2.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceAccountCreateData

        public init(data: Datadog.ServiceAccountCreateData) {
            self.data = data
        }
    }
}
