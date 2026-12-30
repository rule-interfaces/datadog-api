public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTicketCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowTicketCreateAttributes
        public let type: Datadog.ServiceNowTicketCreateData.TypeValue

        public init(attributes: Datadog.ServiceNowTicketCreateAttributes) {
            self.attributes = attributes
            self.type = .tickets
        }

        private init(attributes: Datadog.ServiceNowTicketCreateAttributes, type: Datadog.ServiceNowTicketCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ServiceNowTicketCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowTicketCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tickets
    }
}
