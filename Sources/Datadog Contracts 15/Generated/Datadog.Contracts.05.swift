import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacetValues: FacetValues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabFacetValuesResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.FacetValues: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.FacetValues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/facet-values"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.FacetValues {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.FacetValues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[project_id]")
        public var filterProjectId: Int64
        public var facetType: DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery.FacetType
        public var facetName: String

        public init(filterProjectId: Int64, facetType: DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery.FacetType, facetName: String) {
            self.filterProjectId = filterProjectId
            self.facetType = facetType
            self.facetName = facetName
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery.FacetType {
    public var description: String { rawValue }
}

extension DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery {
    public enum FacetType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case parameter
        case attribute
        case tag
        case metric
    }
}
