public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksAuthMethodResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebhooksAuthMethodAttributes
        public var id: String
        public let type: Datadog.WebhooksAuthMethodResponseData.TypeValue
        public var relationships: Datadog.WebhooksAuthMethodRelationships?

        public init(attributes: Datadog.WebhooksAuthMethodAttributes, id: String, relationships: Datadog.WebhooksAuthMethodRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .webhooksAuthMethod
        }

        private init(attributes: Datadog.WebhooksAuthMethodAttributes, id: String, type: Datadog.WebhooksAuthMethodResponseData.TypeValue, relationships: Datadog.WebhooksAuthMethodRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.WebhooksAuthMethodResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebhooksAuthMethodResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhooksAuthMethod = "webhooks-auth-method"
    }
}
