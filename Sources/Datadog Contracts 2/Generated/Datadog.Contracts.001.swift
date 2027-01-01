public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Catalog.Entity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Datadog.Failure) -> Datadog.EntityResponseArray
        }
    }
}

extension DatadogContracts2.V2.Catalog.Entity.Preview: HTTP.Interface {}

extension DatadogContracts2.V2.Catalog.Entity.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/catalog/entity/preview"
    }
}
