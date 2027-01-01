public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.Incidents.Attachments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Postmortems: Postmortems.Interface, Sendable {
        public protocol Interface {
            func create(incidentId: String, _ request: DatadogContracts5.V2.Incidents.Attachments.Postmortems.Request.Create) async throws(Datadog.Failure) -> Datadog.Attachment
        }
    }
}

extension DatadogContracts5.V2.Incidents.Attachments.Postmortems: HTTP.Interface {}

extension DatadogContracts5.V2.Incidents.Attachments.Postmortems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "attachments/postmortems"
        HTTP.Body.json(DatadogContracts5.V2.Incidents.Attachments.Postmortems.Request.Create.self)
    }
}

extension DatadogContracts5.V2.Incidents.Attachments.Postmortems {
    public enum Request {}
}

extension DatadogContracts5.V2.Incidents.Attachments.Postmortems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemAttachmentRequestData

        public init(data: Datadog.PostmortemAttachmentRequestData) {
            self.data = data
        }
    }
}
