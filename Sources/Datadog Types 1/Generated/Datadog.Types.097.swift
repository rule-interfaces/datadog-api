public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingAttributes: Hashable, Sendable, JSON.Coded {
        public var attributeKey: String?
        public var attributeValue: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var samlAssertionAttributeId: String?

        public init(
            attributeKey: String? = nil,
            attributeValue: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            samlAssertionAttributeId: String? = nil
        ) {
            self.attributeKey = attributeKey
            self.attributeValue = attributeValue
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.samlAssertionAttributeId = samlAssertionAttributeId
        }
    }
}
