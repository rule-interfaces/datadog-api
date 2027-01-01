public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.CostByTag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveBillingDimensions: ActiveBillingDimensions.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.ActiveBillingDimensionsResponse
        }
    }
}

extension DatadogContracts2.V2.CostByTag.ActiveBillingDimensions: HTTP.Interface {}

extension DatadogContracts2.V2.CostByTag.ActiveBillingDimensions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost_by_tag/active_billing_dimensions"
    }
}
