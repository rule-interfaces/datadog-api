public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Ddsql.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabular: Tabular.Interface, Sendable {
        public protocol Interface {
            var fetch: DatadogContracts7.V2.Ddsql.Query.Tabular.Fetch { get }
            func callAsFunction(_ request: DatadogContracts7.V2.Ddsql.Query.Tabular.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.DdsqlTabularQueryResponse
        }
    }
}

extension DatadogContracts7.V2.Ddsql.Query.Tabular: HTTP.Interface {}

extension DatadogContracts7.V2.Ddsql.Query.Tabular.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ddsql/query/tabular"
        HTTP.Body.json(DatadogContracts7.V2.Ddsql.Query.Tabular.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts7.V2.Ddsql.Query.Tabular {
    public enum RequestValues {}
}

extension DatadogContracts7.V2.Ddsql.Query.Tabular.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DdsqlTabularQueryRequestData

        public init(data: Datadog.DdsqlTabularQueryRequestData) {
            self.data = data
        }
    }
}
