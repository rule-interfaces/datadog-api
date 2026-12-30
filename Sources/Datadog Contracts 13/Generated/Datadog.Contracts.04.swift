public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Integrations.ConfluentCloud {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var resources: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources { get }
            func list() async throws(Datadog.Failure) -> Datadog.ConfluentAccountsResponse
            func create(_ request: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse
            func update(accountId: String, _ request: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/confluent-cloud/accounts"
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/confluent-cloud/accounts"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConfluentAccountCreateRequestData

        public init(data: Datadog.ConfluentAccountCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConfluentAccountUpdateRequestData

        public init(data: Datadog.ConfluentAccountUpdateRequestData) {
            self.data = data
        }
    }
}
