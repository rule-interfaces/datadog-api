import Coder_Macros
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

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagKeys: TagKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts6.V2.Cost.TagKeys.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostTagKeysResponse
            func get(tagKey: String, _ query: DatadogContracts6.V2.Cost.TagKeys.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CostTagKeyResponse
        }
    }
}

extension DatadogContracts6.V2.Cost.TagKeys: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.TagKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_keys"
        HTTP.Query.form(DatadogContracts6.V2.Cost.TagKeys.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.Cost.TagKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_keys"
        \.tagKey
        HTTP.Query.form(DatadogContracts6.V2.Cost.TagKeys.Request.GetQuery.self)
    }
}

extension DatadogContracts6.V2.Cost.TagKeys {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.TagKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric]")
        public var filterMetric: String?
        @Named("filter[tags]")
        public var filterTags: [String]?

        public init(filterMetric: String? = nil, filterTags: [String]? = nil) {
            self.filterMetric = filterMetric
            self.filterTags = filterTags
        }
    }
}

extension DatadogContracts6.V2.Cost.TagKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric]")
        public var filterMetric: String?
        @Named("page[size]")
        public var pageSize: Int32?

        public init(filterMetric: String? = nil, pageSize: Int32? = nil) {
            self.filterMetric = filterMetric
            self.pageSize = pageSize
        }
    }
}
