public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServicenowTickets: ServicenowTickets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request.Create) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray
            func update(_ request: DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request.Update) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/servicenow_tickets"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/servicenow_tickets"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CreateServiceNowTicketRequestData]

        public init(data: [Datadog.CreateServiceNowTicketRequestData]) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.ServicenowTickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AttachServiceNowTicketRequestData

        public init(data: Datadog.AttachServiceNowTicketRequestData) {
            self.data = data
        }
    }
}
