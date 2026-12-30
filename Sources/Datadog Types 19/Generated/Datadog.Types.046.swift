public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleDataUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TicketCreationRuleAttributesCreate
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TicketCreationRuleDataUpdate.TypeValue

        public init(attributes: Datadog.TicketCreationRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .ticketCreationRules
        }

        private init(attributes: Datadog.TicketCreationRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TicketCreationRuleDataUpdate.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TicketCreationRuleDataUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TicketCreationRuleDataUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ticketCreationRules = "ticket_creation_rules"
    }
}
