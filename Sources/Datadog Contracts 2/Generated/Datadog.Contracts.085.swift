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
    public struct TagMetadata: TagMetadata.Interface, Sendable {
        public protocol Interface {
            var currency: DatadogContracts2.V2.Cost.TagMetadata.Currency { get }
            var metrics: DatadogContracts2.V2.Cost.TagMetadata.Metrics { get }
            var months: DatadogContracts2.V2.Cost.TagMetadata.Months { get }
            var orchestrators: DatadogContracts2.V2.Cost.TagMetadata.Orchestrators { get }
            var tagSources: DatadogContracts2.V2.Cost.TagMetadata.TagSources { get }
            func list(_ query: DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostTagKeyMetadataResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.TagMetadata.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_metadata"
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.TagMetadata.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[month]")
        public var filterMonth: String
        @Named("filter[provider]")
        public var filterProvider: String?
        @Named("filter[metric]")
        public var filterMetric: String?
        @Named("filter[tag_key]")
        public var filterTagKey: String?
        @Named("filter[daily]")
        public var filterDaily: DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery.FilterDaily?

        public init(
            filterMonth: String,
            filterProvider: String? = nil,
            filterMetric: String? = nil,
            filterTagKey: String? = nil,
            filterDaily: DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery.FilterDaily? = nil
        ) {
            self.filterMonth = filterMonth
            self.filterProvider = filterProvider
            self.filterMetric = filterMetric
            self.filterTagKey = filterTagKey
            self.filterDaily = filterDaily
        }
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery.FilterDaily {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.TagMetadata.Request.ListQuery {
    public enum FilterDaily: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
