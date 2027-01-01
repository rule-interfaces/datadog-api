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

extension DatadogContracts3.V2.Dora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failure: Failure.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts3.V2.Dora.Failure.Request.Create) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.DORAFailureResponse>
            func delete(failureId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Dora.Failure: HTTP.Interface {}

extension DatadogContracts3.V2.Dora.Failure.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dora/failure"
        HTTP.Body.json(DatadogContracts3.V2.Dora.Failure.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.DORAFailureResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.DORAFailureResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts3.V2.Dora.Failure.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dora/failure"
        \.failureId
    }
}

extension DatadogContracts3.V2.Dora.Failure {
    public enum Request {}
}

extension DatadogContracts3.V2.Dora.Failure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORAFailureRequestData

        public init(data: Datadog.DORAFailureRequestData) {
            self.data = data
        }
    }
}
