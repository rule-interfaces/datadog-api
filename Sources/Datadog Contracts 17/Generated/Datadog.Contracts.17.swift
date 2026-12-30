public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExclusionFilters: ExclusionFilters.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFiltersResponse
            func create(
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse
            func get(exclusionFilterId: String) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse
            func replace(
                exclusionFilterId: String,
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse
            func delete(exclusionFilterId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/exclusion_filters"
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/remote_config/products/asm/waf/exclusion_filters"
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/exclusion_filters"
        \.exclusionFilterId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/remote_config/products/asm/waf/exclusion_filters"
        \.exclusionFilterId
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Replace.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/remote_config/products/asm/waf/exclusion_filters"
        \.exclusionFilterId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafExclusionFilterCreateData

        public init(data: Datadog.ApplicationSecurityWafExclusionFilterCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafExclusionFilterUpdateData

        public init(data: Datadog.ApplicationSecurityWafExclusionFilterUpdateData) {
            self.data = data
        }
    }
}
