public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.CloudIntegration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(integration: String) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountsResponse
            func create(integration: String, _ request: DatadogContracts2.V2.CloudIntegration.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse
            func get(integration: String, accountId: String) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse
            func update(
                integration: String,
                accountId: String,
                _ request: DatadogContracts2.V2.CloudIntegration.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse
            func delete(integration: String, accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts: HTTP.Interface {}

extension DatadogContracts2.V2.CloudIntegration.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cloud-integration"
        \.integration
        "accounts"
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cloud-integration"
        \.integration
        "accounts"
        HTTP.Body.json(DatadogContracts2.V2.CloudIntegration.Accounts.Request.Create.self)
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cloud-integration"
        \.integration
        "accounts"
        \.accountId
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cloud-integration"
        \.integration
        "accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts2.V2.CloudIntegration.Accounts.Request.Update.self)
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cloud-integration"
        \.integration
        "accounts"
        \.accountId
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts {
    public enum Request {}
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudIntegrationAccountCreateData

        public init(data: Datadog.CloudIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.CloudIntegration.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudIntegrationAccountUpdateData

        public init(data: Datadog.CloudIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
