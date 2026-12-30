public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.AutomationRuleAction
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var state: Datadog.AutomationRuleAttributes.State
        public var trigger: Datadog.AutomationRuleTrigger
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var query: String?

        public init(
            action: Datadog.AutomationRuleAction,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            state: Datadog.AutomationRuleAttributes.State,
            trigger: Datadog.AutomationRuleTrigger,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            query: String? = nil
        ) {
            self.action = action
            self.createdAt = createdAt
            self.name = name
            self.state = state
            self.trigger = trigger
            self.modifiedAt = modifiedAt
            self.query = query
        }
    }
}

extension Datadog.AutomationRuleAttributes.State {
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

extension Datadog.AutomationRuleAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
