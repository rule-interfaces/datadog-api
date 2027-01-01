public import Datadog_Types
public import Datadog_Types_16
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Csm.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            var facetInfo: DatadogContracts2.V2.Csm.Settings.Hosts.FacetInfo { get }
            var facets: DatadogContracts2.V2.Csm.Settings.Hosts.Facets { get }
            func list(_ query: DatadogContracts2.V2.Csm.Settings.Hosts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CsmUnifiedHostsResponse
        }
    }
}

extension DatadogContracts2.V2.Csm.Settings.Hosts: HTTP.Interface {}

extension DatadogContracts2.V2.Csm.Settings.Hosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/settings/hosts"
        HTTP.Query.form(DatadogContracts2.V2.Csm.Settings.Hosts.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Csm.Settings.Hosts {
    public enum Request {}
}

extension DatadogContracts2.V2.Csm.Settings.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var size: Int32?
        public var query: String?

        public init(page: Int32? = nil, size: Int32? = nil, query: String? = nil) {
            self.page = page
            self.size = size
            self.query = query
        }
    }
}
