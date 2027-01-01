public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Ddsql.Query.Tabular {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fetch: Fetch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.DdsqlTabularQueryResponse
        }
    }
}

extension DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch: HTTP.Interface {}

extension DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ddsql/query/tabular/fetch"
        HTTP.Body.json(DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch {
    public enum RequestValues {}
}

extension DatadogContracts3.V2.Ddsql.Query.Tabular.Fetch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DdsqlTabularQueryFetchRequestData

        public init(data: Datadog.DdsqlTabularQueryFetchRequestData) {
            self.data = data
        }
    }
}
