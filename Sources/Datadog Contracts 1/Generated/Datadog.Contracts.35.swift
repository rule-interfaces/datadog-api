import Coder_Macros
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

extension DatadogContracts1.V2.Apm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts1.V2.Apm.Services.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.ServiceList
        }
    }
}

extension DatadogContracts1.V2.Apm.Services: HTTP.Interface {}

extension DatadogContracts1.V2.Apm.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apm/services"
        HTTP.Query.form(DatadogContracts1.V2.Apm.Services.Request.GetQuery.self)
    }
}

extension DatadogContracts1.V2.Apm.Services {
    public enum Request {}
}

extension DatadogContracts1.V2.Apm.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[env]")
        public var filterEnv: String

        public init(filterEnv: String) {
            self.filterEnv = filterEnv
        }
    }
}
