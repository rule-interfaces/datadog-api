import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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
    public struct Relation: Relation.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.Catalog.Relation.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListRelationCatalogResponse
        }
    }
}

extension DatadogContracts2.V2.Catalog.Relation: HTTP.Interface {}

extension DatadogContracts2.V2.Catalog.Relation.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/catalog/relation"
        HTTP.Query.form(DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Catalog.Relation {
    public enum Request {}
}

extension DatadogContracts2.V2.Catalog.Relation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[type]")
        public var filterType: DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.FilterType?
        @Named("filter[from_ref]")
        public var filterFromRef: String?
        @Named("filter[to_ref]")
        public var filterToRef: String?
        public var include: DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.Include?
        @Named("includeDiscovered")
        public var includeDiscovered: Bool?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterType: DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.FilterType? = nil,
            filterFromRef: String? = nil,
            filterToRef: String? = nil,
            include: DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.Include? = nil,
            includeDiscovered: Bool? = nil
        ) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterType = filterType
            self.filterFromRef = filterFromRef
            self.filterToRef = filterToRef
            self.include = include
            self.includeDiscovered = includeDiscovered
        }
    }
}

extension DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Catalog.Relation.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Catalog.Relation.Request.ListQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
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

extension DatadogContracts2.V2.Catalog.Relation.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case entity
        case schema
    }
}
