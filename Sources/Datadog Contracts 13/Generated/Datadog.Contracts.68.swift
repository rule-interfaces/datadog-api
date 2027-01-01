public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts13.V1.Dashboard.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manual: Manual.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.DashboardListListResponse
            func create(_ request: DatadogContracts13.V1.Dashboard.Lists.Manual.Request.Create) async throws(Datadog.Failure) -> Datadog.DashboardList
            func get(listId: Int64) async throws(Datadog.Failure) -> Datadog.DashboardList
            func replace(listId: Int64, _ request: DatadogContracts13.V1.Dashboard.Lists.Manual.Request.Replace) async throws(Datadog.Failure) -> Datadog.DashboardList
            func delete(listId: Int64) async throws(Datadog.Failure) -> Datadog.DashboardListDeleteResponse
        }
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual: HTTP.Interface {}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard/lists/manual"
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dashboard/lists/manual"
        HTTP.Body.json(DatadogContracts13.V1.Dashboard.Lists.Manual.Request.Create.self)
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard/lists/manual"
        \.listId
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/dashboard/lists/manual"
        \.listId
        HTTP.Body.json(DatadogContracts13.V1.Dashboard.Lists.Manual.Request.Replace.self)
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dashboard/lists/manual"
        \.listId
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual {
    public enum Request {}
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var author: Datadog.V1Creator?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dashboardCount: Int64?
        public var id: Int64?
        public var isFavorite: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(
            name: String,
            author: Datadog.V1Creator? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dashboardCount: Int64? = nil,
            id: Int64? = nil,
            isFavorite: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.author = author
            self.created = created
            self.dashboardCount = dashboardCount
            self.id = id
            self.isFavorite = isFavorite
            self.modified = modified
            self.type = type
        }
    }
}

extension DatadogContracts13.V1.Dashboard.Lists.Manual.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var author: Datadog.V1Creator?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dashboardCount: Int64?
        public var id: Int64?
        public var isFavorite: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(
            name: String,
            author: Datadog.V1Creator? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dashboardCount: Int64? = nil,
            id: Int64? = nil,
            isFavorite: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.author = author
            self.created = created
            self.dashboardCount = dashboardCount
            self.id = id
            self.isFavorite = isFavorite
            self.modified = modified
            self.type = type
        }
    }
}
