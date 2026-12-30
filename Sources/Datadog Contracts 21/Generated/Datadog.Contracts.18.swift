import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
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

extension DatadogContracts21.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quotas: Quotas.Interface, Sendable {
        public protocol Interface {
            var pending: DatadogContracts21.V2.Usage.Quotas.Pending { get }
            func get(quotaNamespace: String, _ query: DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceQuery) async throws(Datadog.Failure) -> Datadog.UsageQuotasListResponse
            func update(
                quotaNamespace: String,
                _ query: DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery2,
                _ request: DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery
            ) async throws(Datadog.Failure) -> Datadog.UsageQuotasBulkResponse
            func get(quotaNamespace: String, id: String, _ query: DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceIdQuery) async throws(Datadog.Failure) -> Datadog.UsageQuotaResponse
            func update(
                quotaNamespace: String,
                id: String,
                _ query: DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceIdQuery,
                _ request: DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceId
            ) async throws(Datadog.Failure) -> Datadog.UsageQuotaResponse
            func delete(quotaNamespace: String, id: String, _ query: DatadogContracts21.V2.Usage.Quotas.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/quotas"
        \.quotaNamespace
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/usage/quotas"
        \.quotaNamespace
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery2.self)
        HTTP.Body.json(DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas.GetQuotaNamespaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/quotas"
        \.quotaNamespace
        \.id
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Request.GetQuotaNamespaceIdQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas.UpdateQuotaNamespaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/usage/quotas"
        \.quotaNamespace
        \.id
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceIdQuery.self)
        HTTP.Body.json(DatadogContracts21.V2.Usage.Quotas.Request.UpdateQuotaNamespaceId.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/usage/quotas"
        \.quotaNamespace
        \.id
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Request.DeleteQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuotaNamespaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(includeDescendants: Bool? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) {
            self.includeDescendants = includeDescendants
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuotaNamespaceQuery2: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?
        public var createOnly: Bool?

        public init(includeDescendants: Bool? = nil, createOnly: Bool? = nil) {
            self.includeDescendants = includeDescendants
            self.createOnly = createOnly
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQuotaNamespaceQuery: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UsageQuotaCreateData]

        public init(data: [Datadog.UsageQuotaCreateData]) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuotaNamespaceIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?

        public init(includeDescendants: Bool? = nil) {
            self.includeDescendants = includeDescendants
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuotaNamespaceIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?

        public init(includeDescendants: Bool? = nil) {
            self.includeDescendants = includeDescendants
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQuotaNamespaceId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UsageQuotaUpdateData

        public init(data: Datadog.UsageQuotaUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?

        public init(includeDescendants: Bool? = nil) {
            self.includeDescendants = includeDescendants
        }
    }
}
