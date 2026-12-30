public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionFilters: RetentionFilters.Interface, Sendable {
        public protocol Interface {
            var exclusion: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion { get }
            var permanent: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent { get }
            func list(id: String) async throws(Datadog.Failure) -> Datadog.RUMRetentionFiltersResponse
            func create(id: String, _ request: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse
            func get(id: String, rfId: String) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse
            func update(id: String, rfId: String, _ request: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Update) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse
            func delete(id: String, rfId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filters"
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/applications"
        \.id
        "retention_filters"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/rum/applications/{}/retention_filters/exclusion", "api/v2/rum/applications/{}/retention_filters/permanent")
        "api/v2/rum/applications"
        \.id
        "retention_filters"
        \.rfId
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        "retention_filters"
        \.rfId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/applications"
        \.id
        "retention_filters"
        \.rfId
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRetentionFilterCreateData

        public init(data: Datadog.RUMRetentionFilterCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRetentionFilterUpdateData

        public init(data: Datadog.RUMRetentionFilterUpdateData) {
            self.data = data
        }
    }
}
