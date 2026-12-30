public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountsResponse
            func create(_ request: DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/coreweave-cloud/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/coreweave-cloud/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/coreweave-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/coreweave-cloud/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/coreweave-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CoreWeaveCloudIntegrationAccountCreateData

        public init(data: Datadog.CoreWeaveCloudIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CoreWeaveCloudIntegrationAccountUpdateData

        public init(data: Datadog.CoreWeaveCloudIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
