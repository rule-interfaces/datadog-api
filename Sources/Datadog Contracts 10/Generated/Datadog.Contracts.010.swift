import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_23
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

extension DatadogContracts10.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var geoipProcessing: DatadogContracts10.V2.Rum.Applications.GeoipProcessing { get }
            var relationships: DatadogContracts10.V2.Rum.Applications.Relationships { get }
            var retentionFilterSuggestions: DatadogContracts10.V2.Rum.Applications.RetentionFilterSuggestions { get }
            var retentionFilters: DatadogContracts10.V2.Rum.Applications.RetentionFilters { get }
            func list(_ query: DatadogContracts10.V2.Rum.Applications.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RUMApplicationsResponse
            func create(_ request: DatadogContracts10.V2.Rum.Applications.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse
            func update(id: String, _ request: DatadogContracts10.V2.Rum.Applications.Request.Update) async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Rum.Applications: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Applications.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/applications"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Applications.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
    }
}

extension DatadogContracts10.V2.Rum.Applications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        HTTP.Body.json(DatadogContracts10.V2.Rum.Applications.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Rum.Applications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/applications"
        \.id
    }
}

extension DatadogContracts10.V2.Rum.Applications {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Applications.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[rum_enabled]")
        public var filterRumEnabled: Bool?
        @Named("filter[product_analytics_enabled]")
        public var filterProductAnalyticsEnabled: Bool?
        @Named("filter[error_focused_mode_enabled]")
        public var filterErrorFocusedModeEnabled: Bool?
        @Named("filter[remote_config_enabled]")
        public var filterRemoteConfigEnabled: Bool?
        @Named("filter[rum_event_processing_state]")
        public var filterRumEventProcessingState: DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterRumEventProcessingState?
        @Named("filter[product_analytics_retention_state]")
        public var filterProductAnalyticsRetentionState: DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterProductAnalyticsRetentionState?

        public init(
            filterRumEnabled: Bool? = nil,
            filterProductAnalyticsEnabled: Bool? = nil,
            filterErrorFocusedModeEnabled: Bool? = nil,
            filterRemoteConfigEnabled: Bool? = nil,
            filterRumEventProcessingState: DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterRumEventProcessingState? = nil,
            filterProductAnalyticsRetentionState: DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterProductAnalyticsRetentionState? = nil
        ) {
            self.filterRumEnabled = filterRumEnabled
            self.filterProductAnalyticsEnabled = filterProductAnalyticsEnabled
            self.filterErrorFocusedModeEnabled = filterErrorFocusedModeEnabled
            self.filterRemoteConfigEnabled = filterRemoteConfigEnabled
            self.filterRumEventProcessingState = filterRumEventProcessingState
            self.filterProductAnalyticsRetentionState = filterProductAnalyticsRetentionState
        }
    }
}

extension DatadogContracts10.V2.Rum.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMApplicationCreate

        public init(data: Datadog.RUMApplicationCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Rum.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMApplicationUpdate

        public init(data: Datadog.RUMApplicationUpdate) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterRumEventProcessingState {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Rum.Applications.Request.ListQuery.FilterProductAnalyticsRetentionState {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Rum.Applications.Request.ListQuery {
    public enum FilterRumEventProcessingState: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case errorFocusedMode = "ERROR_FOCUSED_MODE"
        case none = "NONE"
    }
}

extension DatadogContracts10.V2.Rum.Applications.Request.ListQuery {
    public enum FilterProductAnalyticsRetentionState: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case max = "MAX"
        case none = "NONE"
    }
}
