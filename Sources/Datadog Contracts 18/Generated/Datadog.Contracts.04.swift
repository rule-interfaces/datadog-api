public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Applications.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionFilters: RetentionFilters.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ request: DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RUMRetentionFiltersOrderResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        "relationships/retention_filters"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMRetentionFiltersOrderData]?

        public init(data: [Datadog.RUMRetentionFiltersOrderData]? = nil) {
            self.data = data
        }
    }
}
