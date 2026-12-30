public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TagIndexingRuleUpdateData.TypeValue
        public var attributes: Datadog.TagIndexingRuleUpdateAttributes?

        public init(attributes: Datadog.TagIndexingRuleUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .tagIndexingRules
        }

        private init(type: Datadog.TagIndexingRuleUpdateData.TypeValue, attributes: Datadog.TagIndexingRuleUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TagIndexingRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRules = "tag_indexing_rules"
    }
}
