public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.Ci.Github {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CIAppGitHubAccountsResponse
            func update(_ request: DatadogContracts5.V2.Ci.Github.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.CIAppGitHubAccountResponse
        }
    }
}

extension DatadogContracts5.V2.Ci.Github.Accounts: HTTP.Interface {}

extension DatadogContracts5.V2.Ci.Github.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ci/github/accounts"
    }
}

extension DatadogContracts5.V2.Ci.Github.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ci/github/accounts"
        HTTP.Body.json(DatadogContracts5.V2.Ci.Github.Accounts.Request.Update.self)
    }
}

extension DatadogContracts5.V2.Ci.Github.Accounts {
    public enum Request {}
}

extension DatadogContracts5.V2.Ci.Github.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CIAppGitHubAccountUpdateRequestData

        public init(data: Datadog.CIAppGitHubAccountUpdateRequestData) {
            self.data = data
        }
    }
}
