public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleOrderData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagIndexingRuleOrderAttributes
        public let type: Datadog.TagIndexingRuleOrderData.TypeValue

        public init(attributes: Datadog.TagIndexingRuleOrderAttributes) {
            self.attributes = attributes
            self.type = .tagIndexingRules
        }

        private init(attributes: Datadog.TagIndexingRuleOrderAttributes, type: Datadog.TagIndexingRuleOrderData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TagIndexingRuleOrderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleOrderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRules = "tag_indexing_rules"
    }
}
