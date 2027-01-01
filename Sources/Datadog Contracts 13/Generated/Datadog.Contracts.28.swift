public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.Usage.Summary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableFields: AvailableFields.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.UsageSummaryAvailableFieldsResponse
        }
    }
}

extension DatadogContracts13.V2.Usage.Summary.AvailableFields: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.Summary.AvailableFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/summary/available_fields"
    }
}
