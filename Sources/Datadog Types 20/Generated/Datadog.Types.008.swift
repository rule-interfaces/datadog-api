public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AutomationRuleCreateAttributes
        public let type: Datadog.AutomationRuleCreate.TypeValue

        public init(attributes: Datadog.AutomationRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .rule
        }

        private init(attributes: Datadog.AutomationRuleCreateAttributes, type: Datadog.AutomationRuleCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AutomationRuleCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AutomationRuleCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
