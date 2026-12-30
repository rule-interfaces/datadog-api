public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AutomationRuleUpdate.TypeValue
        public var attributes: Datadog.AutomationRuleCreateAttributes?

        public init(attributes: Datadog.AutomationRuleCreateAttributes? = nil) {
            self.attributes = attributes
            self.type = .rule
        }

        private init(type: Datadog.AutomationRuleUpdate.TypeValue, attributes: Datadog.AutomationRuleCreateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AutomationRuleUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AutomationRuleUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
