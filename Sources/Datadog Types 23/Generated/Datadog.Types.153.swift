public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRulesetRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomRulesetRequestDataAttributes
        public var id: String
        public let type: Datadog.CustomRulesetRequestData.TypeValue

        public init(attributes: Datadog.CustomRulesetRequestDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customRuleset
        }

        private init(attributes: Datadog.CustomRulesetRequestDataAttributes, id: String, type: Datadog.CustomRulesetRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomRulesetRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomRulesetRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRuleset = "custom_ruleset"
    }
}
