public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountsResponse
            func create(
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-audit-logs/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/openai-audit-logs/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-audit-logs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/openai-audit-logs/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/openai-audit-logs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIAuditLogsIntegrationAccountCreateData

        public init(data: Datadog.OpenAIAuditLogsIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIAuditLogsIntegrationAccountUpdateData

        public init(data: Datadog.OpenAIAuditLogsIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
