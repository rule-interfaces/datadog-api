public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Page: Page.Interface, Sendable {
        public protocol Interface {
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.CasesValue.Page.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentPageUUIDResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.CasesValue.Page: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.CasesValue.Page.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "cases/page"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.CasesValue.Page.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.CasesValue.Page {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.CasesValue.Page.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentCreatePageFromIncidentDataRequest

        public init(data: Datadog.IncidentCreatePageFromIncidentDataRequest) {
            self.data = data
        }
    }
}
