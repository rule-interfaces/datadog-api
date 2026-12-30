public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountsResponse
            func create(_ request: DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.DatabricksIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/databricks/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/databricks/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/databricks/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/databricks/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/databricks/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatabricksIntegrationAccountCreateData

        public init(data: Datadog.DatabricksIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.Databricks.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatabricksIntegrationAccountUpdateData

        public init(data: Datadog.DatabricksIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
