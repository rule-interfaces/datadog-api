public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts3.V2.Dem.Journeys.Inferred {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ignored: Ignored.Interface, Sendable {
        public protocol Interface {
            func delete(journeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Ignored: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Ignored.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dem/journeys/inferred/ignored"
        \.journeyId
    }
}
