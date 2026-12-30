public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxRuleDataCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.InboxRuleAttributesCreate
        public let type: Datadog.InboxRuleDataCreate.TypeValue

        public init(attributes: Datadog.InboxRuleAttributesCreate) {
            self.attributes = attributes
            self.type = .inboxRules
        }

        private init(attributes: Datadog.InboxRuleAttributesCreate, type: Datadog.InboxRuleDataCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.InboxRuleDataCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.InboxRuleDataCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inboxRules = "inbox_rules"
    }
}
