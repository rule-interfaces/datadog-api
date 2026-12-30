public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Pages.Link.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentIntegrationMetadataResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Pages.Link: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Pages.Link.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "pages/link"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Pages.Link.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Pages.Link {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Pages.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentOnCallPageDataRequest

        public init(data: Datadog.IncidentOnCallPageDataRequest) {
            self.data = data
        }
    }
}
