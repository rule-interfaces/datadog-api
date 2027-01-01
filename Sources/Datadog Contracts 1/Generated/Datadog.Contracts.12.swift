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

extension DatadogContracts1.V2.AgentlessScanning.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AwsScanOptionsListResponse
            func create(_ request: DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request.Create) async throws(Datadog.Failure) -> Datadog.AwsScanOptionsResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.AwsScanOptionsResponse
            func update(accountId: String, _ request: DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request.Update) async throws(Datadog.Failure)
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws: HTTP.Interface {}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/aws"
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/agentless_scanning/accounts/aws"
        HTTP.Body.json(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request.Create.self)
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/agentless_scanning/accounts/aws"
        \.accountId
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/agentless_scanning/accounts/aws"
        \.accountId
        HTTP.Body.json(DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request.Update.self)
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/agentless_scanning/accounts/aws"
        \.accountId
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws {
    public enum Request {}
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsScanOptionsCreateData

        public init(data: Datadog.AwsScanOptionsCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.AgentlessScanning.Accounts.Aws.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsScanOptionsUpdateData

        public init(data: Datadog.AwsScanOptionsUpdateData) {
            self.data = data
        }
    }
}
