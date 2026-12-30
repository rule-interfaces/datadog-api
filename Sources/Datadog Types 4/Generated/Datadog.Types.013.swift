public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxRuleReorderItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.InboxRuleReorderItem.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.type = .inboxRules
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.InboxRuleReorderItem.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.InboxRuleReorderItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.InboxRuleReorderItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inboxRules = "inbox_rules"
    }
}
