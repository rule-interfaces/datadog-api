public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exclusion: Exclusion.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Datadog.Failure) -> Datadog.RUMExclusionFiltersResponse
            func create(id: String, _ request: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse
            func get(id: String, efId: String) async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse
            func update(
                id: String,
                efId: String,
                _ request: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse
            func delete(id: String, efId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filters/exclusion"
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/applications"
        \.id
        "retention_filters/exclusion"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filters/exclusion"
        \.efId
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        "retention_filters/exclusion"
        \.efId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/applications"
        \.id
        "retention_filters/exclusion"
        \.efId
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMExclusionFilterCreateData

        public init(data: Datadog.RUMExclusionFilterCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMExclusionFilterUpdateData

        public init(data: Datadog.RUMExclusionFilterUpdateData) {
            self.data = data
        }
    }
}
