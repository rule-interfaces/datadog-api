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
    public struct ProjectFacetValues: ProjectFacetValues.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabFacetValuesResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/project-facet-values"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public let facetType: DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery.FacetType
        public var facetName: String

        public init(facetName: String) {
            self.facetName = facetName
            self.facetType = .tag
        }

        private init(facetType: DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery.FacetType, facetName: String) {
            self.facetType = facetType
            self.facetName = facetName
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery.FacetType {
    public var description: String { rawValue }
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery {
    public enum FacetType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case tag
    }
}
