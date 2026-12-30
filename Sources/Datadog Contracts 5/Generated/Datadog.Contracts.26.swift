import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_17
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts5.V2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kind: Kind.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts5.V2.Catalog.Kind.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListKindCatalogResponse
            func create(_ request: Datadog.UpsertCatalogKindRequest) async throws(Datadog.Failure) -> Datadog.UpsertCatalogKindResponse
            func delete(kindId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.Catalog.Kind: HTTP.Interface {}

extension DatadogContracts5.V2.Catalog.Kind.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/catalog/kind"
        HTTP.Query.form(DatadogContracts5.V2.Catalog.Kind.Request.ListQuery.self)
    }
}

extension DatadogContracts5.V2.Catalog.Kind.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/catalog/kind"
        HTTP.Body.json(Datadog.UpsertCatalogKindRequest.self)
    }
}

extension DatadogContracts5.V2.Catalog.Kind.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/catalog/kind"
        \.kindId
    }
}

extension DatadogContracts5.V2.Catalog.Kind {
    public enum Request {}
}

extension DatadogContracts5.V2.Catalog.Kind.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[id]")
        public var filterId: String?
        @Named("filter[name]")
        public var filterName: String?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterId: String? = nil, filterName: String? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterId = filterId
            self.filterName = filterName
        }
    }
}
