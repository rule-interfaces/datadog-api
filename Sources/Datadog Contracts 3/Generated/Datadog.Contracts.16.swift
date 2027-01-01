public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecommendedTests: RecommendedTests.Interface, Sendable {
        public protocol Interface {
            func list(journeyId: String) async throws(Datadog.Failure) -> Datadog.DemRecommendedTestsResponse
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.RecommendedTests: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.RecommendedTests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dem/journeys"
        \.journeyId
        "recommended-tests"
    }
}
