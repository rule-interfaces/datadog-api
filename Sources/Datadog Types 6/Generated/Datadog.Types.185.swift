public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLAssertionAttributeAttributes: Hashable, Sendable, JSON.Coded {
        public var attributeKey: String?
        public var attributeValue: String?

        public init(attributeKey: String? = nil, attributeValue: String? = nil) {
            self.attributeKey = attributeKey
            self.attributeValue = attributeValue
        }
    }
}
