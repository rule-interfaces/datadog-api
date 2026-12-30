import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.TagIndexingRuleData.TypeValue.tagIndexingRules)
        public let type: Datadog.TagIndexingRuleData.TypeValue
        public var attributes: Datadog.TagIndexingRuleAttributes?
        public var id: String?

        public init(attributes: Datadog.TagIndexingRuleAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .tagIndexingRules
        }

        private init(type: Datadog.TagIndexingRuleData.TypeValue, attributes: Datadog.TagIndexingRuleAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TagIndexingRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagIndexingRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagIndexingRules = "tag_indexing_rules"
    }
}
