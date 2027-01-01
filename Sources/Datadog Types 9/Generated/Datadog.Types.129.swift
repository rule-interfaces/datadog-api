public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleRevisionResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiCustomRuleRevisionResponseAttributes
        public var id: String
        public let type: Datadog.AiCustomRuleRevisionResponseData.TypeValue

        public init(attributes: Datadog.AiCustomRuleRevisionResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .aiRuleRevision
        }

        private init(attributes: Datadog.AiCustomRuleRevisionResponseAttributes, id: String, type: Datadog.AiCustomRuleRevisionResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiCustomRuleRevisionResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiCustomRuleRevisionResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiRuleRevision = "ai_rule_revision"
    }
}
