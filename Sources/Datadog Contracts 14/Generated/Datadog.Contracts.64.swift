public import Datadog_Types
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Corrections: Corrections.Interface, Sendable {
        public protocol Interface {
            func list(sloId: String) async throws(Datadog.Failure) -> Datadog.SLOCorrectionListResponse
        }
    }
}

extension DatadogContracts14.V1.Slo.Corrections: HTTP.Interface {}

extension DatadogContracts14.V1.Slo.Corrections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/slo/correction/{}")
        "api/v1/slo"
        \.sloId
        "corrections"
    }
}
