public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Csm.Settings.Hosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacetInfo: FacetInfo.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CsmHostFacetInfoResponse
        }
    }
}

extension DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo: HTTP.Interface {}

extension DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/settings/hosts/facet_info"
        HTTP.Query.form(DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Request.GetQuery.self)
    }
}

extension DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo {
    public enum Request {}
}

extension DatadogContracts6.V2.Csm.Settings.Hosts.FacetInfo.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var facet: String
        public var search: String?
        public var query: String?

        public init(facet: String, search: String? = nil, query: String? = nil) {
            self.facet = facet
            self.search = search
            self.query = query
        }
    }
}
