public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleDataCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TicketCreationRuleAttributesCreate
        public let type: Datadog.TicketCreationRuleDataCreate.TypeValue

        public init(attributes: Datadog.TicketCreationRuleAttributesCreate) {
            self.attributes = attributes
            self.type = .ticketCreationRules
        }

        private init(attributes: Datadog.TicketCreationRuleAttributesCreate, type: Datadog.TicketCreationRuleDataCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TicketCreationRuleDataCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TicketCreationRuleDataCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ticketCreationRules = "ticket_creation_rules"
    }
}
