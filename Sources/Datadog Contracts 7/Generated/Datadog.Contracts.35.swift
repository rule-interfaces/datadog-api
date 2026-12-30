public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_20
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Dem {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journeys: Journeys.Interface, Sendable {
        public protocol Interface {
            var inferred: DatadogContracts7.V2.Dem.Journeys.Inferred { get }
            var search: DatadogContracts7.V2.Dem.Journeys.Search { get }
            var suites: DatadogContracts7.V2.Dem.Journeys.Suites { get }
            var variants: DatadogContracts7.V2.Dem.Journeys.Variants { get }
            var recommendedTests: DatadogContracts7.V2.Dem.Journeys.RecommendedTests { get }
            func create(_ request: DatadogContracts7.V2.Dem.Journeys.Request.Create) async throws(Datadog.Failure) -> Datadog.DemJourneyResponse
            func get(journeyId: String) async throws(Datadog.Failure) -> Datadog.DemJourneyResponse
            func replace(journeyId: String, _ request: DatadogContracts7.V2.Dem.Journeys.Request.Replace) async throws(Datadog.Failure) -> Datadog.DemJourneyResponse
            func delete(journeyId: String) async throws(Datadog.Failure)
            func variantsJourneyId(journeyId: String, _ request: DatadogContracts7.V2.Dem.Journeys.Request.VariantsJourneyId) async throws(Datadog.Failure) -> Datadog.DemVariantResponse
            func suite(journeyId: String, _ request: DatadogContracts7.V2.Dem.Journeys.Request.Suite) async throws(Datadog.Failure) -> Datadog.DemJourneyTestSuiteResponse
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys: HTTP.Interface {}

extension DatadogContracts7.V2.Dem.Journeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dem/journeys"
        HTTP.Body.json(DatadogContracts7.V2.Dem.Journeys.Request.Create.self)
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/dem/journeys/search")
        "api/v2/dem/journeys"
        \.journeyId
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/dem/journeys"
        \.journeyId
        HTTP.Body.json(DatadogContracts7.V2.Dem.Journeys.Request.Replace.self)
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dem/journeys"
        \.journeyId
    }
}

extension DatadogContracts7.V2.Dem.Journeys.VariantsJourneyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dem/journeys"
        \.journeyId
        "variants"
        HTTP.Body.json(DatadogContracts7.V2.Dem.Journeys.Request.VariantsJourneyId.self)
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Suite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dem/journeys"
        \.journeyId
        "suite"
        HTTP.Body.json(DatadogContracts7.V2.Dem.Journeys.Request.Suite.self)
    }
}

extension DatadogContracts7.V2.Dem.Journeys {
    public enum Request {}
}

extension DatadogContracts7.V2.Dem.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemJourneyCreateData

        public init(data: Datadog.DemJourneyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemJourneyCreateData

        public init(data: Datadog.DemJourneyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantsJourneyId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemVariantRequestData

        public init(data: Datadog.DemVariantRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.Dem.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suite: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemCreateJourneyTestSuiteData

        public init(data: Datadog.DemCreateJourneyTestSuiteData) {
            self.data = data
        }
    }
}
