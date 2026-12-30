public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceNowTicketRequestData: Hashable, Sendable, JSON.Coded {
        public var relationships: Datadog.CreateServiceNowTicketRequestDataRelationships
        public let type: Datadog.CreateServiceNowTicketRequestData.TypeValue
        public var attributes: Datadog.CreateServiceNowTicketRequestDataAttributes?

        public init(relationships: Datadog.CreateServiceNowTicketRequestDataRelationships, attributes: Datadog.CreateServiceNowTicketRequestDataAttributes? = nil) {
            self.relationships = relationships
            self.attributes = attributes
            self.type = .servicenowTickets
        }

        private init(
            relationships: Datadog.CreateServiceNowTicketRequestDataRelationships,
            type: Datadog.CreateServiceNowTicketRequestData.TypeValue,
            attributes: Datadog.CreateServiceNowTicketRequestDataAttributes?
        ) {
            self.relationships = relationships
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateServiceNowTicketRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateServiceNowTicketRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicenowTickets = "servicenow_tickets"
    }
}
