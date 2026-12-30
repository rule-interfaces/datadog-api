public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts7.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inferred: Inferred.Interface, Sendable {
        public protocol Interface {
            var ignored: DatadogContracts7.V2.Dem.Journeys.Inferred.Ignored { get }
            var search: DatadogContracts7.V2.Dem.Journeys.Inferred.Search { get }
            func ignore(journeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Inferred: HTTP.Interface {}

extension DatadogContracts7.V2.Dem.Journeys.Inferred.Ignore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dem/journeys/inferred"
        \.journeyId
        "ignore"
    }
}
