public import Datadog_Types
public import Datadog_Types_10
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Dem.Journeys.Suites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Request.Create) async throws(Datadog.Failure) -> Datadog.DemJourneysListResponse
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Suites.Batch: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dem/journeys/suites/batch"
        HTTP.Body.json(DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Suites.Batch {
    public enum Request {}
}

extension DatadogContracts3.V2.Dem.Journeys.Suites.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemBatchGetJourneysData

        public init(data: Datadog.DemBatchGetJourneysData) {
            self.data = data
        }
    }
}
