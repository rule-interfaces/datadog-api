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
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.CloudSecurityManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceFilters: ResourceFilters.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetResourceEvaluationFiltersResponse
            func replace(_ request: DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request.Replace) async throws(Datadog.Failure) -> Datadog.UpdateResourceEvaluationFiltersResponse
        }
    }
}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters: HTTP.Interface {}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cloud_security_management/resource_filters"
        HTTP.Query.form(DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request.GetQuery.self)
    }
}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cloud_security_management/resource_filters"
        HTTP.Body.json(DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request.Replace.self)
    }
}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters {
    public enum Request {}
}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var cloudProvider: String?
        public var accountId: String?
        public var skipCache: Bool?

        public init(cloudProvider: String? = nil, accountId: String? = nil, skipCache: Bool? = nil) {
            self.cloudProvider = cloudProvider
            self.accountId = accountId
            self.skipCache = skipCache
        }
    }
}

extension DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateResourceEvaluationFiltersRequestData

        public init(data: Datadog.UpdateResourceEvaluationFiltersRequestData) {
            self.data = data
        }
    }
}
