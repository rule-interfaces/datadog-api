public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServicenowTickets: ServicenowTickets.Interface, Sendable {
        public protocol Interface {
            func create(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "relationships/servicenow_tickets"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Relationships.ServicenowTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceNowTicketCreateData

        public init(data: Datadog.ServiceNowTicketCreateData) {
            self.data = data
        }
    }
}
