import Coder_Macros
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

extension DatadogContracts2.V2.Cost.TagMetadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagSources: TagSources.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.Cost.TagMetadata.TagSources.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostTagKeySourcesResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata.TagSources: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.TagMetadata.TagSources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_metadata/tag_sources"
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagMetadata.TagSources.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata.TagSources {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.TagMetadata.TagSources.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[month]")
        public var filterMonth: String
        @Named("filter[provider]")
        public var filterProvider: String?
        @Named("filter[metric]")
        public var filterMetric: String?

        public init(filterMonth: String, filterProvider: String? = nil, filterMetric: String? = nil) {
            self.filterMonth = filterMonth
            self.filterProvider = filterProvider
            self.filterMetric = filterMetric
        }
    }
}
