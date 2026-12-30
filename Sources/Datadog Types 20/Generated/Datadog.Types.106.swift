public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRuleDataCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DueDateRuleAttributesCreate
        public let type: Datadog.DueDateRuleDataCreate.TypeValue

        public init(attributes: Datadog.DueDateRuleAttributesCreate) {
            self.attributes = attributes
            self.type = .dueDateRules
        }

        private init(attributes: Datadog.DueDateRuleAttributesCreate, type: Datadog.DueDateRuleDataCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DueDateRuleDataCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DueDateRuleDataCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dueDateRules = "due_date_rules"
    }
}
