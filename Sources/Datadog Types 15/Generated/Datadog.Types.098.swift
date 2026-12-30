import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.TagIndexingRuleExemptionData.TypeValue.tagIndexingRuleExemptions)
        public let type: Datadog.TagIndexingRuleExemptionData.TypeValue
        public var attributes: Datadog.TagIndexingRuleExemptionAttributes?
        public var id: String?

        public init(attributes: Datadog.TagIndexingRuleExemptionAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .tagIndexingRuleExemptions
        }

        private init(type: Datadog.TagIndexingRuleExemptionData.TypeValue, attributes: Datadog.TagIndexingRuleExemptionAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TagIndexingRuleExemptionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleExemptionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRuleExemptions = "tag_indexing_rule_exemptions"
    }
}
