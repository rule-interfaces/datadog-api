public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Webhooks.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create) async throws(Datadog.Failure) -> Datadog.WebhooksIntegration
            func get(webhookName: String) async throws(Datadog.Failure) -> Datadog.WebhooksIntegration
            func update(webhookName: String, _ request: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update) async throws(Datadog.Failure) -> Datadog.WebhooksIntegration
            func delete(webhookName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/webhooks/configuration/webhooks"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/webhooks/configuration/webhooks"
        \.webhookName
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/webhooks/configuration/webhooks"
        \.webhookName
        HTTP.Body.json(DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/webhooks/configuration/webhooks"
        \.webhookName
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var customHeaders: String?
        public var encodeAs: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create.EncodeAs?
        public var payload: String?

        public init(
            name: String,
            url: String,
            customHeaders: String? = nil,
            encodeAs: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create.EncodeAs? = nil,
            payload: String? = nil
        ) {
            self.name = name
            self.url = url
            self.customHeaders = customHeaders
            self.encodeAs = encodeAs
            self.payload = payload
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customHeaders: String?
        public var encodeAs: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update.EncodeAs?
        public var name: String?
        public var payload: String?
        public var url: String?

        public init(
            customHeaders: String? = nil,
            encodeAs: DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update.EncodeAs? = nil,
            name: String? = nil,
            payload: String? = nil,
            url: String? = nil
        ) {
            self.customHeaders = customHeaders
            self.encodeAs = encodeAs
            self.name = name
            self.payload = payload
            self.url = url
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create.EncodeAs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "form": .form
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .form: "form"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Create {
    public enum EncodeAs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case form
        case other(String)
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update.EncodeAs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "form": .form
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .form: "form"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Integration.Webhooks.Configuration.Webhooks.Request.Update {
    public enum EncodeAs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case form
        case other(String)
    }
}
