public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Dora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Incident: Incident.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts7.V2.Dora.Incident.Request.Create) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.DORAFailureResponse>
        }
    }
}

extension DatadogContracts7.V2.Dora.Incident: HTTP.Interface {}

extension DatadogContracts7.V2.Dora.Incident.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dora/incident"
        HTTP.Body.json(DatadogContracts7.V2.Dora.Incident.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.DORAFailureResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.DORAFailureResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts7.V2.Dora.Incident {
    public enum Request {}
}

extension DatadogContracts7.V2.Dora.Incident.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORAFailureRequestData

        public init(data: Datadog.DORAFailureRequestData) {
            self.data = data
        }
    }
}
