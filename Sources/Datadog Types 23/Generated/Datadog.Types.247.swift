public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleset: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomRulesetAttributes
        public var id: String
        public let type: Datadog.CustomRuleset.TypeValue

        public init(attributes: Datadog.CustomRulesetAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customRuleset
        }

        private init(attributes: Datadog.CustomRulesetAttributes, id: String, type: Datadog.CustomRuleset.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomRuleset.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomRuleset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRuleset = "custom_ruleset"
    }
}
