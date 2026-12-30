public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permanent: Permanent.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFiltersResponse
            func get(id: String, permanentRfId: String) async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFilterResponse
            func update(
                id: String,
                permanentRfId: String,
                _ request: DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFilterResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filters/permanent"
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filters/permanent"
        \.permanentRfId
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        "retention_filters/permanent"
        \.permanentRfId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMPermanentRetentionFilterUpdateData

        public init(data: Datadog.RUMPermanentRetentionFilterUpdateData) {
            self.data = data
        }
    }
}
