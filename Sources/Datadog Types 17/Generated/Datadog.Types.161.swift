public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.InboxRuleAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.InboxRuleDataResponse.TypeValue

        public init(attributes: Datadog.InboxRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .inboxRules
        }

        private init(attributes: Datadog.InboxRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.InboxRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.InboxRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.InboxRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inboxRules = "inbox_rules"
    }
}
