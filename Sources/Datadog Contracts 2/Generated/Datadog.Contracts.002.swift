import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entity: Entity.Interface, Sendable {
        public protocol Interface {
            var preview: DatadogContracts2.V2.Catalog.Entity.Preview { get }
            func list(_ query: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListEntityCatalogResponse
            func create(_ request: Datadog.UpsertCatalogEntityRequest) async throws(Datadog.Failure) -> Datadog.UpsertCatalogEntityResponse
            func delete(entityId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Catalog.Entity: HTTP.Interface {}

extension DatadogContracts2.V2.Catalog.Entity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/catalog/entity"
        HTTP.Query.form(DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Catalog.Entity.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/catalog/entity"
        HTTP.Body.json(Datadog.UpsertCatalogEntityRequest.self)
    }
}

extension DatadogContracts2.V2.Catalog.Entity.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/catalog/entity"
        \.entityId
    }
}

extension DatadogContracts2.V2.Catalog.Entity {
    public enum Request {}
}

extension DatadogContracts2.V2.Catalog.Entity.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[id]")
        public var filterId: String?
        @Named("filter[ref]")
        public var filterRef: String?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[kind]")
        public var filterKind: String?
        @Named("filter[owner]")
        public var filterOwner: String?
        @Named("filter[relation][type]")
        public var filterRelationType: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.FilterRelationType?
        @Named("filter[exclude_snapshot]")
        public var filterExcludeSnapshot: String?
        public var include: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.Include?
        @Named("includeDiscovered")
        public var includeDiscovered: Bool?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterId: String? = nil,
            filterRef: String? = nil,
            filterName: String? = nil,
            filterKind: String? = nil,
            filterOwner: String? = nil,
            filterRelationType: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.FilterRelationType? = nil,
            filterExcludeSnapshot: String? = nil,
            include: DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.Include? = nil,
            includeDiscovered: Bool? = nil
        ) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterId = filterId
            self.filterRef = filterRef
            self.filterName = filterName
            self.filterKind = filterKind
            self.filterOwner = filterOwner
            self.filterRelationType = filterRelationType
            self.filterExcludeSnapshot = filterExcludeSnapshot
            self.include = include
            self.includeDiscovered = includeDiscovered
        }
    }
}

extension DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.FilterRelationType {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Catalog.Entity.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Catalog.Entity.Request.ListQuery {
    public enum FilterRelationType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case relationTypeOwns = "RelationTypeOwns"
        case relationTypeOwnedBy = "RelationTypeOwnedBy"
        case relationTypeDependsOn = "RelationTypeDependsOn"
        case relationTypeDependencyOf = "RelationTypeDependencyOf"
        case relationTypePartsOf = "RelationTypePartsOf"
        case relationTypeHasPart = "RelationTypeHasPart"
        case relationTypeOtherOwns = "RelationTypeOtherOwns"
        case relationTypeOtherOwnedBy = "RelationTypeOtherOwnedBy"
        case relationTypeImplementedBy = "RelationTypeImplementedBy"
        case relationTypeImplements = "RelationTypeImplements"
    }
}

extension DatadogContracts2.V2.Catalog.Entity.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case schema
        case rawSchema = "raw_schema"
        case oncall
        case incident
        case relation
    }
}
