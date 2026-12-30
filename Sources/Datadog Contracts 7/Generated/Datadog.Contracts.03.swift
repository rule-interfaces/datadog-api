public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Dashboard.Lists.Manual {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboards: Dashboards.Interface, Sendable {
        public protocol Interface {
            func list(dashboardListId: Int64) async throws(Datadog.Failure) -> Datadog.DashboardListItems
            func create(dashboardListId: Int64, _ request: DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Create) async throws(Datadog.Failure) -> Datadog.DashboardListAddItemsResponse
            func update(
                dashboardListId: Int64,
                _ request: DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.DashboardListUpdateItemsResponse
            func delete(
                dashboardListId: Int64,
                _ request: DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Delete
            ) async throws(Datadog.Failure) -> Datadog.DashboardListDeleteItemsResponse
        }
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards: HTTP.Interface {}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dashboard/lists/manual"
        \.dashboardListId
        "dashboards"
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dashboard/lists/manual"
        \.dashboardListId
        "dashboards"
        HTTP.Body.json(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Create.self)
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/dashboard/lists/manual"
        \.dashboardListId
        "dashboards"
        HTTP.Body.json(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Update.self)
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dashboard/lists/manual"
        \.dashboardListId
        "dashboards"
        HTTP.Body.json(DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Delete.self)
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards {
    public enum Request {}
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardListItemRequest]?

        public init(dashboards: [Datadog.DashboardListItemRequest]? = nil) {
            self.dashboards = dashboards
        }
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardListItemRequest]?

        public init(dashboards: [Datadog.DashboardListItemRequest]? = nil) {
            self.dashboards = dashboards
        }
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardListItemRequest]?

        public init(dashboards: [Datadog.DashboardListItemRequest]? = nil) {
            self.dashboards = dashboards
        }
    }
}
