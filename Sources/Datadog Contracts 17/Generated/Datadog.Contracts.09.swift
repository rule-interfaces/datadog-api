public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.ReferenceTables.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchRows: BatchRows.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts17.V2.ReferenceTables.Queries.BatchRows.Request.Create) async throws(Datadog.Failure) -> Datadog.BatchRowsQueryResponse
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Queries.BatchRows: HTTP.Interface {}

extension DatadogContracts17.V2.ReferenceTables.Queries.BatchRows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reference-tables/queries/batch-rows"
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Queries.BatchRows.Request.Create.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Queries.BatchRows {
    public enum Request {}
}

extension DatadogContracts17.V2.ReferenceTables.Queries.BatchRows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BatchRowsQueryRequestData?

        public init(data: Datadog.BatchRowsQueryRequestData? = nil) {
            self.data = data
        }
    }
}
