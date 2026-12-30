public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedCreateResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecureEmbedCreateResponseAttributes
        public var id: String
        public let type: Datadog.SecureEmbedCreateResponseData.TypeValue

        public init(attributes: Datadog.SecureEmbedCreateResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .secureEmbedCreateResponse
        }

        private init(attributes: Datadog.SecureEmbedCreateResponseAttributes, id: String, type: Datadog.SecureEmbedCreateResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecureEmbedCreateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecureEmbedCreateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secureEmbedCreateResponse = "secure_embed_create_response"
    }
}
