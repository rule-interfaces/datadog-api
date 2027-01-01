public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Integration.Webhooks.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomVariables: CustomVariables.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse
            func get(customVariableName: String) async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse
            func update(
                customVariableName: String,
                _ request: DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.WebhooksIntegrationCustomVariableResponse
            func delete(customVariableName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/webhooks/configuration/custom-variables"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/webhooks/configuration/custom-variables"
        \.customVariableName
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/webhooks/configuration/custom-variables"
        \.customVariableName
        HTTP.Body.json(DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/webhooks/configuration/custom-variables"
        \.customVariableName
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool
        public var name: String
        public var value: String

        public init(isSecret: Bool, name: String, value: String) {
            self.isSecret = isSecret
            self.name = name
            self.value = value
        }
    }
}

extension DatadogContracts14.V1.Integration.Webhooks.Configuration.CustomVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool?
        public var name: String?
        public var value: String?

        public init(isSecret: Bool? = nil, name: String? = nil, value: String? = nil) {
            self.isSecret = isSecret
            self.name = name
            self.value = value
        }
    }
}
