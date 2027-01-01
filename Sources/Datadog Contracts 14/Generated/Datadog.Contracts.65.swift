public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func get(sloId: String, _ query: DatadogContracts14.V1.Slo.History.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SLOHistoryResponse
        }
    }
}

extension DatadogContracts14.V1.Slo.History: HTTP.Interface {}

extension DatadogContracts14.V1.Slo.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/slo/correction/{}")
        "api/v1/slo"
        \.sloId
        "history"
        HTTP.Query.form(DatadogContracts14.V1.Slo.History.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V1.Slo.History {
    public enum Request {}
}

extension DatadogContracts14.V1.Slo.History.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var fromTs: Int64
        public var toTs: Int64
        public var target: Double?
        public var applyCorrection: Bool?

        public init(fromTs: Int64, toTs: Int64, target: Double? = nil, applyCorrection: Bool? = nil) {
            self.fromTs = fromTs
            self.toTs = toTs
            self.target = target
            self.applyCorrection = applyCorrection
        }
    }
}
