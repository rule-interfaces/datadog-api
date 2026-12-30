public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRuleDataUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DueDateRuleAttributesCreate
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.DueDateRuleDataUpdate.TypeValue

        public init(attributes: Datadog.DueDateRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .dueDateRules
        }

        private init(attributes: Datadog.DueDateRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.DueDateRuleDataUpdate.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DueDateRuleDataUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DueDateRuleDataUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dueDateRules = "due_date_rules"
    }
}
