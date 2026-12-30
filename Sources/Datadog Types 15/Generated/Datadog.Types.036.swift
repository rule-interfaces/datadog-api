public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagIndexingRuleExemptionCreateAttributes
        public let type: Datadog.TagIndexingRuleExemptionCreateData.TypeValue

        public init(attributes: Datadog.TagIndexingRuleExemptionCreateAttributes) {
            self.attributes = attributes
            self.type = .tagIndexingRuleExemptions
        }

        private init(attributes: Datadog.TagIndexingRuleExemptionCreateAttributes, type: Datadog.TagIndexingRuleExemptionCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TagIndexingRuleExemptionCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleExemptionCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRuleExemptions = "tag_indexing_rule_exemptions"
    }
}
