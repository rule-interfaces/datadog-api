import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts8.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacetKeys: FacetKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts8.V2.ModelLabApi.FacetKeys.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabFacetKeysResponse
        }
    }
}

extension DatadogContracts8.V2.ModelLabApi.FacetKeys: HTTP.Interface {}

extension DatadogContracts8.V2.ModelLabApi.FacetKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/facet-keys"
        HTTP.Query.form(DatadogContracts8.V2.ModelLabApi.FacetKeys.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.ModelLabApi.FacetKeys {
    public enum Request {}
}

extension DatadogContracts8.V2.ModelLabApi.FacetKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[project_id]")
        public var filterProjectId: Int64

        public init(filterProjectId: Int64) {
            self.filterProjectId = filterProjectId
        }
    }
}
