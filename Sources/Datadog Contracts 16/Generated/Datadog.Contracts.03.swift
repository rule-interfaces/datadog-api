import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Org: Org.Interface, Sendable {
        public protocol Interface {
            var disable: DatadogContracts16.V2.Org.Disable { get }
            var samlConfigurations: DatadogContracts16.V2.Org.SamlConfigurations { get }
            func list(_ query: DatadogContracts16.V2.Org.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ManagedOrgsResponse
        }
    }
}

extension DatadogContracts16.V2.Org: HTTP.Interface {}

extension DatadogContracts16.V2.Org.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org"
        HTTP.Query.form(DatadogContracts16.V2.Org.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.Org {
    public enum Request {}
}

extension DatadogContracts16.V2.Org.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[name]")
        public var filterName: String?

        public init(filterName: String? = nil) {
            self.filterName = filterName
        }
    }
}
