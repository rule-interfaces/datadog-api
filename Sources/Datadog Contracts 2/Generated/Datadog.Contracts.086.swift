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

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.Cost.Tags.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostTagsResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.Tags: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tags"
        HTTP.Query.form(DatadogContracts2.V2.Cost.Tags.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.Tags {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Tags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric]")
        public var filterMetric: String?
        @Named("filter[match]")
        public var filterMatch: String?
        @Named("filter[tags]")
        public var filterTags: [String]?
        @Named("filter[tag_keys]")
        public var filterTagKeys: [String]?
        @Named("page[size]")
        public var pageSize: Int32?

        public init(filterMetric: String? = nil, filterMatch: String? = nil, filterTags: [String]? = nil, filterTagKeys: [String]? = nil, pageSize: Int32? = nil) {
            self.filterMetric = filterMetric
            self.filterMatch = filterMatch
            self.filterTags = filterTags
            self.filterTagKeys = filterTagKeys
            self.pageSize = pageSize
        }
    }
}
