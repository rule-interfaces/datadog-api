public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Integrations.Okta {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OktaAccountsResponse
            func create(_ request: DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.OktaAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.OktaAccountResponse
            func update(accountId: String, _ request: DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.OktaAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/okta/accounts"
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/okta/accounts"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/okta/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/okta/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/okta/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OktaAccount

        public init(data: Datadog.OktaAccount) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.Okta.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OktaAccountUpdateRequestData

        public init(data: Datadog.OktaAccountUpdateRequestData) {
            self.data = data
        }
    }
}
