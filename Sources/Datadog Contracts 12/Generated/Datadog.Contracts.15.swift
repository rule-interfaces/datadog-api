public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Gcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountsResponse
            func create(_ request: DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountResponse
            func update(accountId: String, _ request: DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/gcp/accounts"
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/gcp/accounts"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/gcp/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/gcp/accounts"
        \.accountId
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPSTSServiceAccountData?

        public init(data: Datadog.GCPSTSServiceAccountData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Gcp.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPSTSServiceAccountUpdateRequestData?

        public init(data: Datadog.GCPSTSServiceAccountUpdateRequestData? = nil) {
            self.data = data
        }
    }
}
