public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.AgentlessScanning.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Azure: Azure.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AzureScanOptionsArray
            func create(_ request: DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request.Create) async throws(Datadog.Failure) -> Datadog.AzureScanOptions
            func get(subscriptionId: String) async throws(Datadog.Failure) -> Datadog.AzureScanOptions
            func update(subscriptionId: String, _ request: DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request.Update) async throws(Datadog.Failure) -> Datadog.AzureScanOptions
            func delete(subscriptionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure: HTTP.Interface {}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/azure"
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/agentless_scanning/accounts/azure"
        HTTP.Body.json(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request.Create.self)
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/azure"
        \.subscriptionId
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/agentless_scanning/accounts/azure"
        \.subscriptionId
        HTTP.Body.json(DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request.Update.self)
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/agentless_scanning/accounts/azure"
        \.subscriptionId
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure {
    public enum Request {}
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureScanOptionsData?

        public init(data: Datadog.AzureScanOptionsData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Azure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureScanOptionsInputUpdateData?

        public init(data: Datadog.AzureScanOptionsInputUpdateData? = nil) {
            self.data = data
        }
    }
}
