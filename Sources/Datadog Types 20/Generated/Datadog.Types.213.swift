public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DueDateRuleAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.DueDateRuleDataResponse.TypeValue

        public init(attributes: Datadog.DueDateRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .dueDateRules
        }

        private init(attributes: Datadog.DueDateRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.DueDateRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DueDateRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DueDateRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dueDateRules = "due_date_rules"
    }
}
