public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecureEmbedUpdateRequestAttributes
        public let type: Datadog.SecureEmbedUpdateRequestData.TypeValue

        public init(attributes: Datadog.SecureEmbedUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .secureEmbedUpdateRequest
        }

        private init(attributes: Datadog.SecureEmbedUpdateRequestAttributes, type: Datadog.SecureEmbedUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecureEmbedUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecureEmbedUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secureEmbedUpdateRequest = "secure_embed_update_request"
    }
}
