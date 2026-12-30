public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecureEmbedCreateRequestAttributes
        public let type: Datadog.SecureEmbedCreateRequestData.TypeValue

        public init(attributes: Datadog.SecureEmbedCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .secureEmbedRequest
        }

        private init(attributes: Datadog.SecureEmbedCreateRequestAttributes, type: Datadog.SecureEmbedCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecureEmbedCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecureEmbedCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secureEmbedRequest = "secure_embed_request"
    }
}
