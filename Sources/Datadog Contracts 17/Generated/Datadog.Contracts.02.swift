public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scalar: Scalar.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts17.V2.Query.Scalar.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.ScalarFormulaQueryResponse
        }
    }
}

extension DatadogContracts17.V2.Query.Scalar: HTTP.Interface {}

extension DatadogContracts17.V2.Query.Scalar.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/query/scalar"
        HTTP.Body.json(DatadogContracts17.V2.Query.Scalar.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts17.V2.Query.Scalar {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.Query.Scalar.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScalarFormulaRequest

        public init(data: Datadog.ScalarFormulaRequest) {
            self.data = data
        }
    }
}
