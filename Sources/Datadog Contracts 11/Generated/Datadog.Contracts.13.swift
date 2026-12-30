public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountsResponse
            func create(_ request: DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ElasticCloudIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/elastic-cloud/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/elastic-cloud/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/elastic-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/elastic-cloud/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/elastic-cloud/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ElasticCloudIntegrationAccountCreateData

        public init(data: Datadog.ElasticCloudIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.ElasticCloud.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ElasticCloudIntegrationAccountUpdateData

        public init(data: Datadog.ElasticCloudIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
