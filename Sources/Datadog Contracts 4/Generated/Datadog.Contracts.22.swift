public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2.AppBuilder.Blueprints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slugs: Slugs.Interface, Sendable {
        public protocol Interface {
            func get(slugs: String) async throws(Datadog.Failure) -> Datadog.GetBlueprintsResponse
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Blueprints.Slugs: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Blueprints.Slugs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/blueprints/slugs"
        \.slugs
    }
}
