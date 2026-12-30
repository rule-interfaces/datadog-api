public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.AutomationRuleAction
        public var name: String
        public var trigger: Datadog.AutomationRuleTrigger
        public var query: String?
        public var state: Datadog.AutomationRuleCreateAttributes.State?

        public init(action: Datadog.AutomationRuleAction, name: String, trigger: Datadog.AutomationRuleTrigger, query: String? = nil, state: Datadog.AutomationRuleCreateAttributes.State? = nil) {
            self.action = action
            self.name = name
            self.trigger = trigger
            self.query = query
            self.state = state
        }
    }
}

extension Datadog.AutomationRuleCreateAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Datadog.AutomationRuleCreateAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
