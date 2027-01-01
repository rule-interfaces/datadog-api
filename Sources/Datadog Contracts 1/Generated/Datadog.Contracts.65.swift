public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: DatadogContracts1.V2.CasesValue.Aggregate.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts1.V2.CasesValue.Aggregate.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.CaseAggregateResponse
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Aggregate: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/aggregate"
        HTTP.Query.form(DatadogContracts1.V2.CasesValue.Aggregate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts1.V2.CasesValue.Aggregate.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64?
        public var to: Int64?

        public init(from: Int64? = nil, to: Int64? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseAggregateRequestData

        public init(data: Datadog.CaseAggregateRequestData) {
            self.data = data
        }
    }
}
