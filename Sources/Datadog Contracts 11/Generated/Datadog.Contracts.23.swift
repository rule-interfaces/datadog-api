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

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountsResponse
            func create(
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-compliance/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/openai-compliance/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-compliance/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/openai-compliance/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/openai-compliance/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIComplianceIntegrationAccountCreateData

        public init(data: Datadog.OpenAIComplianceIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIComplianceIntegrationAccountUpdateData

        public init(data: Datadog.OpenAIComplianceIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
