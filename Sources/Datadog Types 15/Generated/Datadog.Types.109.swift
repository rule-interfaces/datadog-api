public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiCustomRuleItem
        public var id: String
        public let type: Datadog.AiCustomRuleResponseData.TypeValue

        public init(attributes: Datadog.AiCustomRuleItem, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .aiRule
        }

        private init(attributes: Datadog.AiCustomRuleItem, id: String, type: Datadog.AiCustomRuleResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiCustomRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiCustomRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiRule = "ai_rule"
    }
}
