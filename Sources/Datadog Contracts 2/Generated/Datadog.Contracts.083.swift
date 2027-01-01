import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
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
    public struct Orchestrators: Orchestrators.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.Cost.TagMetadata.Orchestrators.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostOrchestratorsResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata.Orchestrators: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.TagMetadata.Orchestrators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_metadata/orchestrators"
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagMetadata.Orchestrators.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagMetadata.Orchestrators {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.TagMetadata.Orchestrators.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[month]")
        public var filterMonth: String
        @Named("filter[provider]")
        public var filterProvider: String?

        public init(filterMonth: String, filterProvider: String? = nil) {
            self.filterMonth = filterMonth
            self.filterProvider = filterProvider
        }
    }
}
