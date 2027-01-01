import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_2
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomCosts: CustomCosts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.Cost.CustomCosts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CustomCostsFileListResponse
            func replace(
                _ query: DatadogContracts2.V2.Cost.CustomCosts.Request.ReplaceQuery,
                _ request: [Datadog.CustomCostsFileLineItem]
            ) async throws(Datadog.Failure) -> Datadog.CustomCostsFileUploadResponse
            func get(fileId: String) async throws(Datadog.Failure) -> Datadog.CustomCostsFileGetResponse
            func update(fileId: String, _ request: DatadogContracts2.V2.Cost.CustomCosts.Request.Update) async throws(Datadog.Failure) -> Datadog.CustomCostsFileUploadResponse
            func delete(fileId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.CustomCosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/custom_costs"
        HTTP.Query.form(DatadogContracts2.V2.Cost.CustomCosts.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cost/custom_costs"
        HTTP.Query.form(DatadogContracts2.V2.Cost.CustomCosts.Request.ReplaceQuery.self)
        HTTP.Body.json([Datadog.CustomCostsFileLineItem].self)
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/custom_costs"
        \.fileId
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/custom_costs"
        \.fileId
        HTTP.Body.json(DatadogContracts2.V2.Cost.CustomCosts.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/custom_costs"
        \.fileId
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.CustomCosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("filter[status]")
        public var filterStatus: String?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[provider]")
        public var filterProvider: [String]?
        public var sort: String?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, filterStatus: String? = nil, filterName: String? = nil, filterProvider: [String]? = nil, sort: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.filterStatus = filterStatus
            self.filterName = filterName
            self.filterProvider = filterProvider
            self.sort = sort
        }
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var aiProvider: Bool?

        public init(aiProvider: Bool? = nil) {
            self.aiProvider = aiProvider
        }
    }
}

extension DatadogContracts2.V2.Cost.CustomCosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomCostsFileUpdateData

        public init(data: Datadog.CustomCostsFileUpdateData) {
            self.data = data
        }
    }
}
