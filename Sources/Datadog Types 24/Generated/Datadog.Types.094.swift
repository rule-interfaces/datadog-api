public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagIndexingRuleCreateAttributes
        public let type: Datadog.TagIndexingRuleCreateData.TypeValue

        public init(attributes: Datadog.TagIndexingRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .tagIndexingRules
        }

        private init(attributes: Datadog.TagIndexingRuleCreateAttributes, type: Datadog.TagIndexingRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TagIndexingRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRules = "tag_indexing_rules"
    }
}
