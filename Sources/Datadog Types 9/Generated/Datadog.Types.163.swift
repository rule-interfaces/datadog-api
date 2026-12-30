public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var value: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(key: String, name: String, value: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.key = key
            self.name = name
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
