public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksIntegration: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var customHeaders: String?
        public var encodeAs: Datadog.WebhooksIntegration.EncodeAs?
        public var payload: String?

        public init(name: String, url: String, customHeaders: String? = nil, encodeAs: Datadog.WebhooksIntegration.EncodeAs? = nil, payload: String? = nil) {
            self.name = name
            self.url = url
            self.customHeaders = customHeaders
            self.encodeAs = encodeAs
            self.payload = payload
        }
    }
}

extension Datadog.WebhooksIntegration.EncodeAs {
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

extension Datadog.WebhooksIntegration {
    public enum EncodeAs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case form
        case other(String)
    }
}
