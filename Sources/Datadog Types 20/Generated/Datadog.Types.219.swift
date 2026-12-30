public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRulesetResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiCustomRulesetResponseAttributes
        public var id: String
        public let type: Datadog.AiCustomRulesetResponseData.TypeValue

        public init(attributes: Datadog.AiCustomRulesetResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .aiRuleset
        }

        private init(attributes: Datadog.AiCustomRulesetResponseAttributes, id: String, type: Datadog.AiCustomRulesetResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiCustomRulesetResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiCustomRulesetResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiRuleset = "ai_ruleset"
    }
}
