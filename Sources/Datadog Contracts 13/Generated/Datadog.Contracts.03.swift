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

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Datadog.Failure) -> Datadog.ConfluentResourcesResponse
            func create(
                accountId: String,
                _ request: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse
            func get(accountId: String, resourceId: String) async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse
            func update(
                accountId: String,
                resourceId: String,
                _ request: DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse
            func delete(accountId: String, resourceId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        "resources"
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        "resources"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        "resources"
        \.resourceId
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        "resources"
        \.resourceId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/confluent-cloud/accounts"
        \.accountId
        "resources"
        \.resourceId
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConfluentResourceRequestData

        public init(data: Datadog.ConfluentResourceRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConfluentResourceRequestData

        public init(data: Datadog.ConfluentResourceRequestData) {
            self.data = data
        }
    }
}
