public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigReadAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var value: JSON
        public var valueType: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(description: String, name: String, value: JSON, valueType: String, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.description = description
            self.name = name
            self.value = value
            self.valueType = valueType
            self.modifiedAt = modifiedAt
        }
    }
}
