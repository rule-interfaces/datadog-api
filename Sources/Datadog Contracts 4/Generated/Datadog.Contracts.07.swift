public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Apm.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionFilters: RetentionFilters.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.RetentionFiltersResponse
            func create(_ request: DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Create) async throws(Datadog.Failure) -> Datadog.RetentionFilterCreateResponse
            func get(filterId: String) async throws(Datadog.Failure) -> Datadog.RetentionFilterResponse
            func replace(filterId: String, _ request: DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Replace) async throws(Datadog.Failure) -> Datadog.RetentionFilterResponse
            func delete(filterId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters: HTTP.Interface {}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apm/config/retention-filters"
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/apm/config/retention-filters"
        HTTP.Body.json(DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apm/config/retention-filters"
        \.filterId
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/apm/config/retention-filters"
        \.filterId
        HTTP.Body.json(DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Replace.self)
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/apm/config/retention-filters"
        \.filterId
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters {
    public enum Request {}
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RetentionFilterCreateData

        public init(data: Datadog.RetentionFilterCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Apm.Config.RetentionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RetentionFilterUpdateData

        public init(data: Datadog.RetentionFilterUpdateData) {
            self.data = data
        }
    }
}
