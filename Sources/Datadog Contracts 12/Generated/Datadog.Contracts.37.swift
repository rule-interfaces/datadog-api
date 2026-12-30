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

extension DatadogContracts12.V2.Integration.Opsgenie {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpsgenieAccountsResponse
            func create(_ request: DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.OpsgenieAccountResponse
            func update(accountId: String, _ request: DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.OpsgenieAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/opsgenie/accounts"
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/opsgenie/accounts"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/opsgenie/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/opsgenie/accounts"
        \.accountId
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieAccountCreateData

        public init(data: Datadog.OpsgenieAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieAccountUpdateData

        public init(data: Datadog.OpsgenieAccountUpdateData) {
            self.data = data
        }
    }
}
