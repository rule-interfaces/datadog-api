public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TicketCreationRuleAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TicketCreationRuleDataResponse.TypeValue

        public init(attributes: Datadog.TicketCreationRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .ticketCreationRules
        }

        private init(attributes: Datadog.TicketCreationRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TicketCreationRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TicketCreationRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TicketCreationRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ticketCreationRules = "ticket_creation_rules"
    }
}
