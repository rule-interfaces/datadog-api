public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachServiceNowTicketRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AttachServiceNowTicketRequestDataAttributes
        public var relationships: Datadog.AttachServiceNowTicketRequestDataRelationships
        public let type: Datadog.AttachServiceNowTicketRequestData.TypeValue

        public init(attributes: Datadog.AttachServiceNowTicketRequestDataAttributes, relationships: Datadog.AttachServiceNowTicketRequestDataRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .servicenowTickets
        }

        private init(
            attributes: Datadog.AttachServiceNowTicketRequestDataAttributes,
            relationships: Datadog.AttachServiceNowTicketRequestDataRelationships,
            type: Datadog.AttachServiceNowTicketRequestData.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.AttachServiceNowTicketRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AttachServiceNowTicketRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicenowTickets = "servicenow_tickets"
    }
}
