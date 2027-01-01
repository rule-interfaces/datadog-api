public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trace: Trace.Interface, Sendable {
        public protocol Interface {
            func get(traceId: String, _ query: DatadogContracts13.V2.Trace.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.TraceResponse
        }
    }
}

extension DatadogContracts13.V2.Trace: HTTP.Interface {}

extension DatadogContracts13.V2.Trace.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/trace"
        \.traceId
        HTTP.Query.form(DatadogContracts13.V2.Trace.Request.GetQuery.self)
    }
}

extension DatadogContracts13.V2.Trace {
    public enum Request {}
}

extension DatadogContracts13.V2.Trace.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeFields: [String]?

        public init(includeFields: [String]? = nil) {
            self.includeFields = includeFields
        }
    }
}
