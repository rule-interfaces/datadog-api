public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.AgentlessScanning.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gcp: Gcp.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.GcpScanOptionsArray
            func create(_ request: DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request.Create) async throws(Datadog.Failure) -> Datadog.GcpScanOptions
            func get(projectId: String) async throws(Datadog.Failure) -> Datadog.GcpScanOptions
            func update(projectId: String, _ request: DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request.Update) async throws(Datadog.Failure) -> Datadog.GcpScanOptions
            func delete(projectId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp: HTTP.Interface {}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/gcp"
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/agentless_scanning/accounts/gcp"
        HTTP.Body.json(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request.Create.self)
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/gcp"
        \.projectId
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/agentless_scanning/accounts/gcp"
        \.projectId
        HTTP.Body.json(DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request.Update.self)
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/agentless_scanning/accounts/gcp"
        \.projectId
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp {
    public enum Request {}
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GcpScanOptionsData?

        public init(data: Datadog.GcpScanOptionsData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.AgentlessScanning.Accounts.Gcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GcpScanOptionsInputUpdateData?

        public init(data: Datadog.GcpScanOptionsInputUpdateData? = nil) {
            self.data = data
        }
    }
}
