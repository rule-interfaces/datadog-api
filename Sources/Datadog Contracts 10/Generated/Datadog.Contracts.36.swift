public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Incidents.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Postmortem: Postmortem.Interface, Sendable {
        public protocol Interface {
            func create(incidentId: String) async throws(Datadog.Failure) -> Datadog.IncidentAIPostmortemResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Ai.Postmortem: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Ai.Postmortem.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "ai/postmortem"
    }
}
