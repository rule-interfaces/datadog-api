public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagIndexingRuleExemptionUpdateAttributes
        public let type: Datadog.TagIndexingRuleExemptionUpdateData.TypeValue

        public init(attributes: Datadog.TagIndexingRuleExemptionUpdateAttributes) {
            self.attributes = attributes
            self.type = .tagIndexingRuleExemptions
        }

        private init(attributes: Datadog.TagIndexingRuleExemptionUpdateAttributes, type: Datadog.TagIndexingRuleExemptionUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TagIndexingRuleExemptionUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleExemptionUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRuleExemptions = "tag_indexing_rule_exemptions"
    }
}
