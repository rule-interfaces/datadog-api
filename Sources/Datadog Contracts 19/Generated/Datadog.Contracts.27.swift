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

extension DatadogContracts19.V2.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(sloId: String, _ query: DatadogContracts19.V2.Slo.Status.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SloStatusResponse
        }
    }
}

extension DatadogContracts19.V2.Slo.Status: HTTP.Interface {}

extension DatadogContracts19.V2.Slo.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/slo"
        \.sloId
        "status"
        HTTP.Query.form(DatadogContracts19.V2.Slo.Status.Request.GetQuery.self)
    }
}

extension DatadogContracts19.V2.Slo.Status {
    public enum Request {}
}

extension DatadogContracts19.V2.Slo.Status.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var fromTs: Int64
        public var toTs: Int64
        public var disableCorrections: Bool?

        public init(fromTs: Int64, toTs: Int64, disableCorrections: Bool? = nil) {
            self.fromTs = fromTs
            self.toTs = toTs
            self.disableCorrections = disableCorrections
        }
    }
}
