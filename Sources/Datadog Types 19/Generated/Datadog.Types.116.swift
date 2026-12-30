public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedUpdateResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecureEmbedUpdateResponseAttributes
        public var id: String
        public let type: Datadog.SecureEmbedUpdateResponseData.TypeValue

        public init(attributes: Datadog.SecureEmbedUpdateResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .secureEmbedUpdateResponse
        }

        private init(attributes: Datadog.SecureEmbedUpdateResponseAttributes, id: String, type: Datadog.SecureEmbedUpdateResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecureEmbedUpdateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecureEmbedUpdateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secureEmbedUpdateResponse = "secure_embed_update_response"
    }
}
