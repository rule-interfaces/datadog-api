public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Dora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failures: Failures.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts7.V2.Dora.Failures.Request.Create) async throws(Datadog.Failure) -> Datadog.DORAFailuresListResponse
            func get(failureId: String) async throws(Datadog.Failure) -> Datadog.DORAFailureFetchResponse
        }
    }
}

extension DatadogContracts7.V2.Dora.Failures: HTTP.Interface {}

extension DatadogContracts7.V2.Dora.Failures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dora/failures"
        HTTP.Body.json(DatadogContracts7.V2.Dora.Failures.Request.Create.self)
    }
}

extension DatadogContracts7.V2.Dora.Failures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dora/failures"
        \.failureId
    }
}

extension DatadogContracts7.V2.Dora.Failures {
    public enum Request {}
}

extension DatadogContracts7.V2.Dora.Failures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORAListFailuresRequestData

        public init(data: Datadog.DORAListFailuresRequestData) {
            self.data = data
        }
    }
}
