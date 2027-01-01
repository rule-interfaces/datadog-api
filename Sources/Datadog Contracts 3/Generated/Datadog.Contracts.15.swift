public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            func replace(variantId: String, _ request: DatadogContracts3.V2.Dem.Journeys.Variants.Request.Replace) async throws(Datadog.Failure) -> Datadog.DemVariantResponse
            func delete(variantId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Variants: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.Variants.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/dem/journeys/variants"
        \.variantId
        HTTP.Body.json(DatadogContracts3.V2.Dem.Journeys.Variants.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Variants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dem/journeys/variants"
        \.variantId
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Variants {
    public enum Request {}
}

extension DatadogContracts3.V2.Dem.Journeys.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemVariantRequestData

        public init(data: Datadog.DemVariantRequestData) {
            self.data = data
        }
    }
}
