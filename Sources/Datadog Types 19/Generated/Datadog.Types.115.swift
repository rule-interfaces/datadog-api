public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedGetResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecureEmbedGetResponseAttributes
        public var id: String
        public let type: Datadog.SecureEmbedGetResponseData.TypeValue

        public init(attributes: Datadog.SecureEmbedGetResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .secureEmbedGetResponse
        }

        private init(attributes: Datadog.SecureEmbedGetResponseAttributes, id: String, type: Datadog.SecureEmbedGetResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecureEmbedGetResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecureEmbedGetResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secureEmbedGetResponse = "secure_embed_get_response"
    }
}
